Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644319;
	b=Iw9F0dsqIWa5jICy3RZJlwstpK9P75HyppO2BINDLwHDjnWYbTQnY9tRLqm3XBAxnLhv
	 pZD3oQnr3hclJlrsYQb1UyQpYYqdrLmkkG4t94ON1SsCXaBwNNZsvvF2M2zCWnFNjtCCO
	 0UBmwMdEQ0gKFY72gbVdwc2R4Q/H0tgo5q0nCg6rLIgdtcMVwBu+LWXB8OoSFdjHIR303
	 EldcuZ0/RoLjwjUQoBFA1lU4BLvqfzbe22FDeybXNYQpoKDGCAj0b/1OHhKFuwGyso5fg
	 CphQxmuODk0VA/3JVgcfUiJlPgXR794YG2oNdxarqGd+eJWm3KOtY9kS4ti757CdIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zzHpf/rgY5G45/NkYqxK/6ybr6ql5QmmlaCOu3VoQUw=;
	b=ybsNjxk95SyDLh9cNZjMlEb29GR706FuyxIRS0Bwr1256zLF7Gq3Irpp+Vq1vljcgL2j
	 zW5fs3XGPeywu+Y8+a3HBbTqrKe//BrcVpWaIQWazkKMxAYJrt4ZK/2jC7bJYJed1QR+P
	 bulsHX5YPK24trN+8iLvwUdJ6qfYc6uzndjDwDalv3Rg2UEiFCc0oTvnboOtJZEZ9MXo7
	 SJgDQ3RmgVOEk5ea1ev0KIEqqwT3huSq/Yq6+9plpClrnzn3p/RxcTT5V/pjAbKE6XTCL
	 Lz+XzXdILBBh5yfz4Fn3p/CINVFC+2HQX1B2QVCGMmQttLeC7pdiKvKebpcDKzeF9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAjcwSak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AF7606A31D;
	Mon,  7 Dec 2026 11:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAjcwSak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE2B1F00A12;
	Mon,  7 Dec 2026 11:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644319;
	bh=zzHpf/rgY5G45/NkYqxK/6ybr6ql5QmmlaCOu3VoQUw=;
	h=From:To:Cc:Subject:Date;
	b=CAjcwSakb7zNzdoyV5xwUVZtAiWOvq85zhLgbSbH1Wq7BLZ7bV5y3MQFlJRBAltM0
	 kSA86hweTrtrja360TauEQprZC0ZqyhIrvMt3Tg8eSjJsH58kLzhFHSA54cK2RsI4g
	 5xCGmYRZTDmMwBlIJGcb7Hu5aJDi5ze3hG12i3AnjeGMm/8pEPSUKJc4frEm7BAxo8
	 h2iFb94QQ8IUUIaiapMAFuTiB/Rgc5LF4ayiIPUR8Ts+6rXMBOWYXxrlqziOqdbd02
	 0iWl9lpwrY6bn9Tz0oFRKBALSnuzoz7uZnblOKv8OcyfyTwiFDa0mAJsl/t1WfWcCd
	 wOP1amcYhbhcA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	Michal Kalderon <mkalderon@marvell.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	Rajesh Borundia <rajesh.borundia@cavium.com>,
	Ram Amrani <Ram.Amrani@cavium.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Sindhu Devale <sindhu.devale@intel.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Yang Li <yang.lee@linux.alibaba.com>
Subject: [PATCH 00/10] RDMA: Fix 10 critical bugs across bnxt_re, erdma, qedr, and irdma
Date: Mon,  7 Dec 2026 11:50:58 +0000
Message-ID: <20261207115153.2995616-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses ten critical issues across bnxt_re, erdma, qedr,
and irdma, grouped by driver.  The fixes cover SRQ SGE and resource
allocation ordering, device init error cleanup, umem and user CQ
validation, QP XArray publication ordering, double DMA frees, QP
creation error propagation, and IRQ affinity teardown.

Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Chandramohan Akula <chandramohan.akula@broadcom.com>
Cc: Cheng Xu <chengyou@linux.alibaba.com>
Cc: Devesh Sharma <devesh.sharma@broadcom.com>
Cc: Doug Ledford <dledford@redhat.com>
Cc: Eddie Wai <eddie.wai@broadcom.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kai Shen <kaishen@linux.alibaba.com>
Cc: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>
Cc: Kashyap Desai <kashyap.desai@broadcom.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Cc: Michal Kalderon <mkalderon@marvell.com>
Cc: Mustafa Ismail <mustafa.ismail@intel.com>
Cc: Rajesh Borundia <rajesh.borundia@cavium.com>
Cc: Ram Amrani <Ram.Amrani@cavium.com>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>
Cc: Shiraz Saleem <shiraz.saleem@intel.com>
Cc: Sindhu Devale <sindhu.devale@intel.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Wei Yongjun <weiyongjun1@huawei.com>
Cc: Yang Li <yang.lee@linux.alibaba.com>

Lee Jones (10):
  RDMA/bnxt_re: Validate SGE count in bnxt_re_post_srq_recv()
  RDMA/bnxt_re: Clear en_info->rdev on bnxt_re_dev_init() failure
  RDMA/bnxt_re: Allocate SRQ SWQ before creating HW SRQ
  RDMA/erdma: Check ib_umem_find_best_pgsz() return value in
    erdma_mem_init()
  RDMA/erdma: Validate user CQ buffer length in erdma_init_user_cq()
  RDMA/erdma: Reserve QP XArray slot before publishing QP
  RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
  RDMA/qedr: Preserve error code in qedr_create_user_qp()
  RDMA/irdma: Clear pbl_allocated after freeing PBLE on registration
    error
  RDMA/irdma: Do not set affinity hint when request_irq() fails

 drivers/infiniband/hw/bnxt_re/ib_verbs.c  |  7 +++++
 drivers/infiniband/hw/bnxt_re/main.c      |  5 +++-
 drivers/infiniband/hw/bnxt_re/qplib_fp.c  | 31 ++++++++++++-----------
 drivers/infiniband/hw/erdma/erdma_verbs.c | 19 +++++++++-----
 drivers/infiniband/hw/irdma/hw.c          |  8 +++---
 drivers/infiniband/hw/irdma/verbs.c       |  4 ++-
 drivers/infiniband/hw/qedr/verbs.c        | 11 +++-----
 7 files changed, 50 insertions(+), 35 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

