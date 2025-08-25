package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.entity.ArchComponentUrl;
import com.nineshadow.arch.vo.PathVo;

import java.util.List;

/**
 * *@Class:  IArchComponentUrlService
 * *@author: xkn
 * *@create: 2022-08-08 12:23
 * *                    _ooOoo_
 * *                   o8888888o
 * *                  88" . "88
 * *                   (| -_- |)
 * *                    O\ = /O
 * *               ____/`---'\____
 * *              .   ' \\| |// `.
 * *               / \\||| : |||// \
 * *             / _||||| -:- |||||- \
 * *               | | \\\ - /// | |
 * *             | \_| ''\---/'' | |
 * *              \ .-\__ `-` ___/-. /
 * *           ___`. .' /--.--\ `. . __
 * *        ."" '< `.___\_<|>_/___.' >'"".
 * *       | | : `- \`.;`\ _ /`;.`/ - ` : | |
 * *         \ \ `-. \_ __\ /__ _/ .-` / /
 * * ======`-.____`-.___\_____/___.-`____.-'======
 * *                    `=---='
 * *
 * * .............................................
 * *          佛祖保佑             永无BUG
 **/
public interface IArchComponentUrlService extends IService<ArchComponentUrl> {
    /**
     * 保存组件接口
     * @param path
     */
    void saveOrUpdatePathVo(List<PathVo> path, ArchComponent component);

    /**
     * 查看接口否存在
     * @param componentId
     * @param reqUrl
     * @param method
     * @return
     */
    ArchComponentUrl getByComponentIdAndUrlAndMethod(Integer componentId, String reqUrl, String method);
}
