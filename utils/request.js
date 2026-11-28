const mock=require('./mock');
// 统一请求层：替换此模块即可接入云函数或自有服务端。
function request({url,data={},method='GET'}){return new Promise(resolve=>setTimeout(()=>{if(url==='/pets')return resolve(mock.pets);if(url==='/orders')return resolve(mock.orders);if(url==='/coupons')return resolve(mock.coupons);if(url==='/services')return resolve(mock.services);if(url==='/routes')return resolve(mock.routes);if(url==='/reviews')return resolve(mock.reviews);if(url==='/quote'){const base=Number(data.base||520),weightFee=Math.max(0,Number(data.weight||0)-5)*25;return resolve({base,weightFee,total:base+weightFee});}if(url==='/submit-order')return resolve({id:`PR${Date.now().toString().slice(-8)}`,status:'待支付',...data});resolve({ok:true,method,data});},120));}
module.exports={request};
