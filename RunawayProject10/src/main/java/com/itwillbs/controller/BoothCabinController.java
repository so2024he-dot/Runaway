package com.itwillbs.controller;

import java.util.List;
import javax.inject.Inject;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import com.itwillbs.domain.BoothCabinVO;
import com.itwillbs.service.BoothCabinService;

@Controller
@RequestMapping("/boothcabin")
public class BoothCabinController {
    
    @Inject
    private BoothCabinService boothCabinService;
    
    // 부스+사물함 예약
    @PostMapping("/reserve")
    @ResponseBody
    public ResponseEntity<String> reserveBoothCabin(@RequestBody BoothCabinVO vo) {
        try {
            boothCabinService.reserveBoothCabin(vo);
            return new ResponseEntity<>("부스+사물함 예약 성공", HttpStatus.OK);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>("부스+사물함 예약 실패: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    // 부스+사물함 조회
    @GetMapping("/{room_id}")
    @ResponseBody
    public ResponseEntity<BoothCabinVO> getBoothCabin(@PathVariable int room_id) {
        try {
            BoothCabinVO boothCabin = boothCabinService.getBoothCabin(room_id);
            if (boothCabin != null) {
                return new ResponseEntity<>(boothCabin, HttpStatus.OK);
            }
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    // 부스+사물함 목록 조회
    @GetMapping("/list")
    @ResponseBody
    public ResponseEntity<List<BoothCabinVO>> getBoothCabinList() {
        try {
            List<BoothCabinVO> boothCabinList = boothCabinService.getBoothCabinList();
            return new ResponseEntity<>(boothCabinList, HttpStatus.OK);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    // 회원별 부스+사물함 예약 조회
    @GetMapping("/member/{member_id}")
    @ResponseBody
    public ResponseEntity<List<BoothCabinVO>> getBoothCabinByMember(@PathVariable int member_id) {
        try {
            List<BoothCabinVO> memberBoothCabins = boothCabinService.getBoothCabinByMember(member_id);
            return new ResponseEntity<>(memberBoothCabins, HttpStatus.OK);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    // 부스+사물함 예약 취소
    @DeleteMapping("/{room_id}")
    @ResponseBody
    public ResponseEntity<String> cancelBoothCabin(@PathVariable int room_id) {
        try {
            boothCabinService.cancelBoothCabin(room_id);
            return new ResponseEntity<>("부스+사물함 예약 취소 성공", HttpStatus.OK);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>("부스+사물함 예약 취소 실패: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
}