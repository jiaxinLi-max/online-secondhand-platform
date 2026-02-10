package com.example.njuhelper.service.serviceImpl;

import com.example.njuhelper.po.Account;
import com.example.njuhelper.po.Product;
import com.example.njuhelper.po.Stockpile;
import com.example.njuhelper.repository.AccountRepository;
import com.example.njuhelper.repository.ProductRepository;
import com.example.njuhelper.repository.StockpileRepository;
import com.example.njuhelper.service.ProductService;
import com.example.njuhelper.vo.ProductVO;
import com.example.njuhelper.vo.StockpileVO;
import org.springframework.beans.factory.annotation.Autowired;

import com.example.njuhelper.exception.TomatoMallException;
import org.springframework.stereotype.Service;

import javax.transaction.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ProductServiceImpl implements ProductService {
    @Autowired
    ProductRepository productRepository;

    @Autowired
    StockpileRepository stockpileRepository;

    @Autowired
    AccountRepository accountRepository;


    //获取商品列表
    @Override
    public List<ProductVO> getAllProductInfo(){
        return productRepository.findAll().stream().map(Product::toVO).collect(Collectors.toList());
    }

    //获取商品特定信息
    @Override
    public ProductVO getProductInfo(String id){
        try {

            Integer productId = Integer.valueOf(id);  // 把String类型的id转为Integer
            System.out.println(productId);  // 打印错误的 ID 格式
            Product product = productRepository.findById(productId).orElse(null);
            if (product == null) {
                throw TomatoMallException.productNotExist();
            }
            return product.toVO();
        } catch (NumberFormatException e) {
            System.out.println("Invalid ID format: " + id);  // 打印错误的 ID 格式
            throw TomatoMallException.invalidProductId();
        }
    }

    //获取某一个用户的商品信息
    @Override
    public List<ProductVO> getAllMyProductInfo(String userId){
        try {

            Integer id = Integer.valueOf(userId);  // 把String类型的id转为Integer
            System.out.println(userId);  // 打印错误的 ID 格式
            Account user=accountRepository.findById(id).orElse(null);
            if (user == null) {
                throw TomatoMallException.userNotExist();
            }
            return productRepository.findByUserId(id).stream().map(Product::toVO).collect(Collectors.toList());
        } catch (NumberFormatException e) {
            System.out.println("Invalid ID format: " + userId);  // 打印错误的 ID 格式
            throw TomatoMallException.invalidUserId();
        }
    }

    //更新商品信息
    @Override
    @Transactional
    public String updateProductInfo(ProductVO productVO){
        Product product = productRepository.findById(productVO.getId()).orElse(null);
        if (product == null) {
            throw TomatoMallException.productNotExist();
        }
        product.setTitle(productVO.getTitle());
        product.setPrice(productVO.getPrice());
        product.setDescription(productVO.getDescription());
        product.setCover(productVO.getCover());
        product.setDetail(productVO.getDetail());
        product.setContact(productVO.getContact());


        productRepository.save(product);
        return "更新成功";
    }

    //添加商品
    @Override
    public ProductVO addProduct(ProductVO productVO){
        // 1. 判断商品是否已存在
        Product product = productRepository.findByTitle(productVO.getTitle());
        if (product != null) {
            throw TomatoMallException.titleAlreadyExist();
        }

        // 3. 构建 Product 实体对象
        Product newProduct = productVO.toPO();
        Stockpile stockpile = new Stockpile();
        stockpile.setAmount(1);
        stockpile.setFrozen(0);
        stockpile.setProduct(newProduct);  // 维护方
        newProduct.setStockpile(stockpile); // 被维护方
        productRepository.save(newProduct);

        return newProduct.toVO(); // 返回保存后的 ProductVO
    }


    //删除商品
    @Override
    @Transactional
    public String deleteProduct(String id){
        try {
            Integer productId = Integer.valueOf(id);  // 转换为 Integer 类型
            Product product = productRepository.findById(productId).orElse(null);
            if (product == null) {
                throw TomatoMallException.productNotExist();
            }

            // 删除商品
            stockpileRepository.deleteByProductId(productId);  // 根据 productId 删除库存信息
            productRepository.deleteById(productId);
            return "删除成功";
        } catch (NumberFormatException e) {
            throw TomatoMallException.invalidProductId();  // 处理无效的ID格式
        }
    }

    //更新商品库存
    @Override
    public String updateStock(String productId, StockpileVO stockpileVO){
        try {
            Integer id = Integer.valueOf(productId);  // 转换为 Integer 类型
            Product product = productRepository.findById(id).orElse(null);
            if (product == null) {
                throw TomatoMallException.productNotExist();
            }
            Stockpile stockpile = stockpileRepository.findByProductId(id);
            if (stockpile == null) {
                stockpile = new Stockpile();
                stockpile.setAmount(0);
                stockpile.setProduct(product);
            }

            stockpile.setAmount(stockpileVO.getAmount()); // 更新库存数
            stockpileRepository.save(stockpile);

            return "调整库存成功"; // 返回操作成功
        } catch (NumberFormatException e) {
            throw TomatoMallException.invalidProductId();  // 处理无效的ID格式
        }
    }

    //查询商品库存
    @Override
    public StockpileVO getStock(String id){
        try {
            Integer productId = Integer.valueOf(id);  // 转换为 Integer 类型
            Product product = productRepository.findById(productId).orElse(null);
            if (product == null) {
                throw TomatoMallException.productNotExist();
            }
            Stockpile stockpile = stockpileRepository.findByProductId(productId);
            if (stockpile == null) {
                stockpile = new Stockpile();
                stockpile.setAmount(0);
                stockpile.setProduct(product);
                stockpileRepository.save(stockpile);
            }
            return stockpile.toVO();
        } catch (NumberFormatException e) {
            throw TomatoMallException.invalidProductId();  // 处理无效的ID格式
        }
    }
}
