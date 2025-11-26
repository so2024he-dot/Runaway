package com.itwillbs.service;

import java.util.List;
import javax.inject.Inject;
import org.springframework.stereotype.Service;
import com.itwillbs.domain.CabinVO;
import com.itwillbs.persistence.CabinDAO;

@Service
public class CabinService {
    
    @Inject
    private CabinDAO cabinDAO;
    
    // 사물함 예약 (available한 사물함을 occupied로 변경)
    public void reserveCabin(CabinVO vo) {
        // 이용 가능한 사물함 중 첫 번째 사물함 가져오기
        List<CabinVO> availableCabins = cabinDAO.getAvailableCabin();
        
        if (availableCabins != null && !availableCabins.isEmpty()) {
            CabinVO cabin = availableCabins.get(0);
            vo.setCabinet_id(cabin.getCabinet_id());
            vo.setCabinet_number(cabin.getCabinet_number());
            cabinDAO.updateCabinReservation(vo);
        } else {
            throw new RuntimeException("이용 가능한 사물함이 없습니다.");
        }
    }
    
    // 사물함 조회
    public CabinVO getCabin(int cabinet_id) {
        return cabinDAO.getCabin(cabinet_id);
    }
    
    // 사물함 목록 조회
    public List<CabinVO> getCabinList() {
        return cabinDAO.getCabinList();
    }
    
    // 사물함 예약 취소
    public void cancelCabin(int cabinet_id) {
        cabinDAO.deleteCabin(cabinet_id);
    }
    
    // 회원별 사물함 예약 조회
    public List<CabinVO> getCabinByMember(int member_id) {
        return cabinDAO.getCabinByMember(member_id);
    }
    
    // 이용 가능한 사물함 조회
    public List<CabinVO> getAvailableCabin() {
        return cabinDAO.getAvailableCabin();
    }
}