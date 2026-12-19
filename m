Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706867;
	b=ISNvZD9zqCMByC+BH96E0DYeEED1zGfpmkF0Bg8DO0j4/zPEu4RXLVueuPBKChd6GlFL
	 12pkOcCQKJxl+vlw89NIvYi1jv1Wua3rjXpl2Nn6y4cctniaXTYfxI49P65N2y0IR63Mc
	 czDrSjvdq0aVXDm3qEYTwdfh1xbvzUHoXhT1nv9/2LFQ1GIV6ZIWCZlH1I1Kng69iJYVl
	 nnHNOGlQV7OoXKTYE+KnpF43jOTU4du7vTqrhvYFDEPAaWkj6fbTWcrsVox/JXaBdY9Oa
	 qBytMkC6ejTsyM2hqU4nITejnWl1jiwrKGIp5jGcaEmjpZrCwB7ELNQ93ubP6BybgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vg5JpgK8E10mynHdyhGd39TiqoV0O8MS4ZvwfqkSw84=;
	b=NnJJvlIlUE1V492zohI4uFVygfGlLAKsTEgSLtpCKGwnVL6HC/3R1/XmWOgG575yc8A1
	 /oQ8iedN1D8H65axsE6iDUbyvrmRZ/NMACLLjZJLnk38bMm/YxUrOEc7gUX8R6k6/UJPB
	 zDAzAGT1NQsZndv6snnn+paEpLXE5lMOETglF+v8vLwffKTcwKBujoffLzDMWJnr00vA0
	 RseNhVCC2GNNiUlw+Vc3d2BHfggKvulhCDD2qcuZr0MrlHNLDsVc+DOOs8vgQlkOi+N8e
	 xMhyjS2ThzLWSQz5ci0ElftDMt2yo2AvKmlypex8hA4coRsgnpQs3AweYNs6TNEPFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jDkm4bk6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756F2606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jDkm4bk6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1927145f8f.0
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1797706866; x=1798311666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg5JpgK8E10mynHdyhGd39TiqoV0O8MS4ZvwfqkSw84=;
        b=jDkm4bk62eILAuCZj44C3ATQF2SIuD79dnrTmIiH++gnT9GefUzi796HcfpUo918eu
         yuIPTD6Vxoar/AL/DC9BLDpMw4EeaWAHcBmh0+z1JOHAb0qnEwwQcF7QbH0bNPYamAsb
         gnY4NnqaDxVOOTZAmJtOM/dhkFeerItq9WmyS916INgoW7KpeqlPKGibAXXhdGIcTL0O
         UCBpria5knUSwQ39Ui3ELo8OTG8aKdTimrVMcSL1bZzcYd1ofUk8mlaMyES4CzTlWQCl
         yo02x5XtARMr/csf7O+aUGE2SJp+U44GGX/XNLhFFK18Fx6p6n6pWyltTCvIYnUw36ud
         5FEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706866; x=1798311666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg5JpgK8E10mynHdyhGd39TiqoV0O8MS4ZvwfqkSw84=;
        b=ID1YYDmJ6SBF/rGCZI4/0Od6kjkfx4/3XQq051dhFcCy2g+V9Tlvgt73RGfdb9a/a4
         xghJMqH2qMm7QlMLnWqWs2LWDyb5DOa8pCcrDQKhtM1QY2LHwITbDngXGwnke4HoXvl6
         7uUKMIYRm1fysMr6fZjpsfwBayvy9ECwJrLhLjp9Ex8IbtZ1HWkP19qb3lErrPx1sU/q
         8GP43lqrEm4FXQyMAkV5MRDPWVPkI2g+bl75FHN/L0pNcB+sFaFDAEgpM3F2A+GEfEaN
         0iAsqAkK/nG6Qq6QZz9B0pCth+65yRaNCtstz8JedMRd2RZyXEUwUxusYFTKae+lYNS5
         nxPg==
X-Gm-Message-State: AB4q+uEGCAc6Uc5N2OWW20jjjs4OQmPEyKxm6P9OTFddRZoUd0WjyPDf
	pzv3TYIVLZpX81+UIw5Nc1n+K/0v9se5xxvyUSaxvASk+hGfXjf2mMSjJfKz5T9V949nXebVepV
	T+yDOb2Jobkn4
X-Gm-Gg: AZFdTZfh32aC0RSPRgh6irWnn+lp3tZxd5IvR81odMYLUPZi9bubJNibctnPoxbH8fi
	kl0ggoL1Vb/kNM8nyRylMfdti0g7ThGudR+mbJKpn1AZmjN6UvzxpZtYss7nnN50LNzAxCs1BXs
	TRKn+m+KjPq7AFwf3CzVKEdy01KWc7U5JaGrGdlq0d1NEYp1RpGoHZi2D+EjMAIj4ZwJFIS+3fF
	Zfg9vj715gXdvzyMsn+DnN8zWIx4LUkDagPBIYLwmxuvD70QZz3qZRCzTnI36xYFTRd/HeKU25V
	R1nxM4UxnbUCqFDV7RiA1+boukIenFdQGNYl8SS0DPpPg7bWbPxyMLZq+2NPhZLDXwFJitpcrSC
	1dvfnRsbCkczrbxLp8b59ILHyS6+TMneL0vHfb+SWAs9R1G+LuC0mIkYeHOj6Jz5HnXtEl8Baye
	l0ZzXI5RrB8kKZzflCYx3hjYA/HsImzbvifwmTlChp51x74ZF2HWNg8zyUE+HPTqRILcXs2l3uk
	LxB5x1TXLCMzndsRIUXHROwjtI+6Z3t99JBveJ4ix2I3RzCzmWqGafzCB8ppqZZUbR0kkuF1MoQ
	EH40MO2lC6/l3+cq1w0bUInPKftj/+/B4D0eD/vcYgyR0nDLIEWo4gjEoLQXVpVpdpGI8ZSzncj
	tu0UQjJo=
X-Received: by 2002:a05:6000:451a:20b0:4a2:ee0f:4fa3 with SMTP id ffacd0b85a97d-4eede9a0cf7mr3352233f8f.8.1797706865278;
        Sat, 19 Dec 2026 11:01:05 -0800 (PST)
Received: from aurora.localdomain ([194.154.40.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4634bsm5881616f8f.19.2026.12.19.11.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:01:03 -0800 (PST)
From: Vangelis Tasoulas <vangelis@tasoulas.net>
To: linux-rdma@vger.kernel.org
Cc: zyjzyj2000@gmail.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	vangelis@tasoulas.net,
	vangelis@meta.com,
	wguay@meta.com,
	dagmoxnes@meta.com
Subject: [PATCH 0/3] RDMA/rxe: Fix send-queue completion error statuses
Date: Sat, 19 Dec 2026 21:00:30 +0200
Message-ID: <20261219190033.1659786-1-vangelis@tasoulas.net>
X-Mailer: git-send-email 2.43.0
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

This series fixes three send-queue completion behaviors in rdma_rxe to
match the IBTA spec 11.6.2 and Table 83.

The flush fix is a prerequisite for the two status fixes: the send-queue
flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
WQE the error occurred in, overwriting the status rxe_requester() had
assigned it. It now keeps that WQE's own status and flushes only the WQEs
behind it.

With that in place: return -EFAULT for an invalid MR lookup in
copy_data(), so the request path completes the work request with a
Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
data segments sum past the port's maximum message size with a
Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
did not detect.

Vangelis Tasoulas (3):
  RDMA/rxe: Respect WC statuses when flushing SEND WQEs
  RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
  RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR

 drivers/infiniband/sw/rxe/rxe_comp.c | 25 ++++++++++++++++++++-----
 drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
 drivers/infiniband/sw/rxe/rxe_req.c  | 12 ++++++++++++
 3 files changed, 39 insertions(+), 7 deletions(-)

-- 
2.43.0

