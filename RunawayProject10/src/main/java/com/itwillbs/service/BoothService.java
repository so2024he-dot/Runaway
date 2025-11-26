package com.itwillbs.service;

import java.util.List;
import javax.inject.Inject;
import org.springframework.stereotype.Service;
import com.itwillbs.domain.BoothVO;
import com.itwillbs.persistence.BoothDAO;

@Service
public class BoothService {
    
    @Inject
    private BoothDAO boothDAO;
    
    // 부스 예약 (available한 부스를 occupied로 변경)
    public void reserveBooth(BoothVO vo) {
        // 이용 가능한 부스 중 첫 번째 부스 가져오기
        List<BoothVO> availableBooths = boothDAO.getAvailableBooth();
        
        if (availableBooths != null && !availableBooths.isEmpty()) {
            BoothVO booth = availableBooths.get(0);
            vo.setBooth_id(booth.getBooth_id());
            vo.setBooth_number(booth.getBooth_number());
            boothDAO.updateBoothReservation(vo);
        } else {
            throw new RuntimeException("이용 가능한 부스가 없습니다.");
        }
    }
    
    // 부스 조회
    public BoothVO getBooth(int booth_id) {
        return boothDAO.getBooth(booth_id);
    }
    
    // 부스 목록 조회
    public List<BoothVO> getBoothList() {
        return boothDAO.getBoothList();
    }
    
    // 부스 예약 취소
    public void cancelBooth(int booth_id) {
        boothDAO.deleteBooth(booth_id);
    }
    
    // 회원별 부스 예약 조회
    public List<BoothVO> getBoothByMember(int member_id) {
        return boothDAO.getBoothByMember(member_id);
    }
    
    // 이용 가능한 부스 조회
    public List<BoothVO> getAvailableBooth() {
        return boothDAO.getAvailableBooth();
    }
}