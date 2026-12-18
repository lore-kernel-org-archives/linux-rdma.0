Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576002;
	b=rPqnZA19gHDU90g1kAcumHgtV7Cr5wn1CY8qx64g5uIyNE6WYCiZ2peOJxk4uOuzi0Z6
	 aWYhVm5FGPvOxirGbRZoBnMEsAS/ba0Z9pnI/vy5a2UyX6CvSbebYzLRgq6H55WrbRDz3
	 33+1k1HqHvxo3iSiVqH8fS5HYOPgy2FrpkFMHx72/DolcPsqP5viXfRu7l4mZacMHlKyV
	 CPS/6HYg6g1fMsYGdG9DrYJ4krzWWZn/S2+w6OwxtRH2lg6TxRcFOSlx1XiLJmRSIHOTS
	 NYMMR1lCyyvkwAQnBn4tC4B11Ze9OQP2ZBxayVRPmE/vD884miuud7y7kiVg+w+DDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
	b=o6FY85CkSybnRVVU5RbOukyFiuVrnIrmLQzn0DOeI/QrPKYzF4apQrBKH37/wgUrMIhp
	 vJk63zSVCh5ieGdzz2pu/frbyI5mmi4bi27JswKuz44pwj+M7vLHW4nt0PiELDzD1j63i
	 BT+zu9dzK8VJ+CR2YALAFRjiNilcCmWP+FtNj9LpfusaDXhVRvWA7rFPuP9G0Ahnl0DEm
	 QFNFn85ZYBuQyZqLhWP85HsJ+5mxjuPEyBYLRmHT5Br5Nwj+DKiC8qLPratZT2XkLXYlk
	 +JKF7zFD+W35vS9pQ104P2B78RaaTqGTvM3SF0nosKtReHwXTwGoPZZJHH+ho4ir06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/K+1+gx";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A56D606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 06:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A56D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/K+1+gx
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so2006608c88.0
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576001; x=1798180801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
        b=o/K+1+gx78TBJ2Lexf5H5voL/QjlSfyy1E5ZNFyWPJfUunGK42ZZVqDxLqeUHd2ybm
         1GyT0Dnpm/mP07GtCkT9n4WEKo5Db1lAS6r/rXGfe9CcwUVouQhkl+C0tajdLXeKhsHr
         LaMfRHXC03PesAiRwAFuM8eYEg9H8jEXbctzHT3FKl6igD1oFNcgI3IE3DgPE41xbm2v
         KYejlGjqoDgrDlYJMbpjKfmJFe2FRKo4mAQ1ACq/SaZ6yHhHAAmSDrC+iRu9bQARaLN/
         x9Z/s5iP2GeecOV2puzK7/Vg2DIX/totJEOH928Xzo6M+/EXRjfqP3fN+1M5mkCbTilw
         g1Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576001; x=1798180801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
        b=gHMnyZzdvPvbzXIA+ZAcamOSJammvQ3kLElo/HhGkKiaGDT68H2oqdIieN+neUfVMI
         kWP6p5u1//W9k8ObggVD/6C7HV+FjqZqPjvkYSHfqu1cl1vDdwXjJry4nw6/vimLAFm1
         RoAl/A07GMiKLfvpp2Q8Cl//D2JJliCwa0QhUqWY9VJRJJX9TP5c+HZMvAXp36SsQKQQ
         8ZkGNLlT6Nx6a+371KSg1wrf/aLAwiqDpXSeebGKrr5a2/Vy6lXZ31TQ31TJG5jQ4FUs
         eTJtMuyiglGvvCT0xoa98Hx1FsGHkzlXNK/DgSUcxfDUsCcLuKDFXKRxpWwzNtQ05JDw
         8ttQ==
X-Forwarded-Encrypted: i=1; AL+hErH1wFe1OuTjkSAoTDPXtejrDw3/2uWfSmG2OplEVXMemt2pi3k0ALkHuCk/peUrKysY9ZZV2WXsb6Y+@vger.kernel.org
X-Gm-Message-State: AB4q+uHI/6XQ3v1Dh73rQQdk3+O2OxXqP+lDSyyi4EzJXTB0I6vWDrK1
	UGzb6YWkQyMQV46BO5CP51HIJM9hI678fN+edO03Q519DnhQcZ1pNqLFd8Xra8WN
X-Gm-Gg: AZFdTZcmvhIepBrLSbFs+ffv0FPegEDjN78LGI9Zb1D2fFqrulGxakC92yZiHKE1Tse
	IGf5QlLELaN+TOeUvI2PLq+WNTo9cl8CzgKAS3A3dOt3EjeNRFqWn5AD2ytVTUvQee3kmHMiF/j
	M2qF1JnM1E7HPlmCEdtpUTBGq+Y9Ctp0cPgOIViUumGgXUJqifuxrOkmvmD5RVMjHcxjMWSTBub
	7Vv+NvgRCF5qBYk1hnnCfI9DzheHWq8BiBgE8Nqx2qu9kXYGqU1CEhDDHtiptHqyajCvA6GsvK8
	GslfUz6GfDNaUjVOeYiXBFGS28D505GIXFpxdT1QKYiQtJuM8dl44D78u70gmT6HIE2vUee1AYS
	PW3KaOAdzaNUjSlvz+wT9ze74MpTiTKKo6ReblcOH0JlYZ5Qtk7ep/+21fBatqc/AacmWjIarYi
	TLiD52K4k1DOSwHyorDF7D21zM+vDXK0pMmq/M5DmXkDRfU+w8IBDKEJdPFVuyo7laJ6Wf7/yCf
	5vH8li+CgohzYhYebQ/DtRFtLsXkA7BucGBkEunOYBeHlb6SbBf/q+eGa3NBSexT5kgQbuRs9qy
	ffkWtzuNaPRj5SrXGnpFfW08qA74s9tx+PswgDP61XChSapZIUn6LykIQEgjMinkWpL86C/H+k0
	w/uXSgAXYlw+/J/YZUJEyq+QqrOwnMQZiwncPQtAeNvVhANH7F1A=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7637:250a with SMTP id a92af1059eb24-1bc0788f60bmr4031070c88.8.1797576001439;
        Thu, 17 Dec 2026 22:40:01 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm23384895c88.5.2026.12.17.22.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:01 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org
Cc: kaike.wan@intel.com,
	mike.marciniszyn@cornelisnetworks.com,
	dledford@redhat.com,
	mitko.haralanov@intel.com,
	jubin.john@intel.com,
	dean.luick@intel.com,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] IB/hfi1: Remove unused trace events
Date: Fri, 18 Dec 2026 12:09:27 +0530
Message-ID: <20261218063927.5062-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 4bd00b55c978 ("IB/hfi1: Add AIP tx traces") introduced
hfi1_txq_xmit_stopped, which has no callers.

Commit 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
removed the caller of hfi1_mmu_invalidate, leaving that event unused.

Remove both unused events.

With the tested x86-64 configuration and
CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
2522 bytes in trace.o: 1386 bytes in text and 1136 bytes in data.

Fixes: 4bd00b55c978 ("IB/hfi1: Add AIP tx traces")
Fixes: 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/infiniband/hw/hfi1/trace_rx.h | 26 --------------------------
 drivers/infiniband/hw/hfi1/trace_tx.h |  5 -----
 2 files changed, 31 deletions(-)

diff --git a/drivers/infiniband/hw/hfi1/trace_rx.h b/drivers/infiniband/hw/hfi1/trace_rx.h
index 8d5e12fe88a5..e986d099178d 100644
--- a/drivers/infiniband/hw/hfi1/trace_rx.h
+++ b/drivers/infiniband/hw/hfi1/trace_rx.h
@@ -76,32 +76,6 @@ TRACE_EVENT(hfi1_receive_interrupt,
 		      )
 );
 
-TRACE_EVENT(hfi1_mmu_invalidate,
-	    TP_PROTO(unsigned int ctxt, u16 subctxt, const char *type,
-		     unsigned long start, unsigned long end),
-	    TP_ARGS(ctxt, subctxt, type, start, end),
-	    TP_STRUCT__entry(
-			     __field(unsigned int, ctxt)
-			     __field(u16, subctxt)
-			     __string(type, type)
-			     __field(unsigned long, start)
-			     __field(unsigned long, end)
-			     ),
-	    TP_fast_assign(
-			__entry->ctxt = ctxt;
-			__entry->subctxt = subctxt;
-			__assign_str(type);
-			__entry->start = start;
-			__entry->end = end;
-	    ),
-	    TP_printk("[%3u:%02u] MMU Invalidate (%s) 0x%lx - 0x%lx",
-		      __entry->ctxt,
-		      __entry->subctxt,
-		      __get_str(type),
-		      __entry->start,
-		      __entry->end
-		      )
-	    );
 
 #endif /* __HFI1_TRACE_RX_H */
 
diff --git a/drivers/infiniband/hw/hfi1/trace_tx.h b/drivers/infiniband/hw/hfi1/trace_tx.h
index c0ba6b0a2c4e..d88a65d143bf 100644
--- a/drivers/infiniband/hw/hfi1/trace_tx.h
+++ b/drivers/infiniband/hw/hfi1/trace_tx.h
@@ -985,11 +985,6 @@ DEFINE_EVENT(/* queued */
 	TP_ARGS(txq)
 );
 
-DEFINE_EVENT(/* xmit_stopped */
-	hfi1_ipoib_txq_template, hfi1_txq_xmit_stopped,
-	TP_PROTO(struct hfi1_ipoib_txq *txq),
-	TP_ARGS(txq)
-);
 
 DEFINE_EVENT(/* xmit_unstopped */
 	hfi1_ipoib_txq_template, hfi1_txq_xmit_unstopped,
-- 
2.47.3

