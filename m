Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747911;
	b=nx+E59t5EgR/hoCpw6k+lsXn9Y0nek1yYtoKCpzEeqEiLWCf24N9v3VGTtLRCv6VGK/Q
	 en6iC6eVbqa16oPgHGagG0DZ92I8qz6CC1nObWuM4X6ZZtsVPJQv2SsAixAxEd+55J+FP
	 wsLdjDxmsob8ktyVSzA1LPH0DFns1pUKbiTY9IpcxxpHJyEUihcKsPn5XupLsVZZAE8+w
	 W8qwLH3eOtUGTlitps6/hj93+j/sFt38FEnqEjwIREHR7L4RX5wiN8+YLSQE5IC98dM1V
	 BdLmRkCjHtAKFdjnGBPmHxJ9j8sRYfbzyyc5EznNN7hFEw1PuHgYawSPQG21X8kuTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747911;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=p+3F3KKKT5VK48n/U7VnwqQEwcFJOv7Vhf84ISIWcWE=;
	b=pzDeZ4ywZmv/w4I9NM1dxbwIYwAVfgowP5RHNVNSHO+llDkXp3FIKU6ER1xdyexe3RYr
	 w8Dlq7FgRmGAiigU3Bnr6eLuGiQbDRDfC4++LDXgkAtXpyGI//hwmImP7N7TF12dBWUWf
	 KnH6z+YYzmfk2woRi6Z4GQGdRI0ZPK3voPdohHegNv+9+R8bUjbZUQntEMi4s7k1kpuv7
	 HWDZEKQL4vZ2C5KLP+7pEkbM5GaYS9ulj+CiJed7VdGOiudYnGBgX117C89f74lYOw4Kj
	 MNUtUjHWth6MJy29wECA8ts0JBzhC0u6X1AaZJeRnS37PeZSPqm/zIu3ReVnv9F4Ppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V2tsvo5D;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E61C606A336
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E61C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V2tsvo5D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796747911; x=1828283911;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=p+3F3KKKT5VK48n/U7VnwqQEwcFJOv7Vhf84ISIWcWE=;
  b=V2tsvo5DQDS1PkoeplKVYj9/SCjlo026tr7b4pTkZvp0bV8HIPbk4xjg
   IMBzKPoxz1AcVqRrg0OnFRZt/T9Dp/ZtsI7cBmxU6mcFrdgoienUSKD5R
   JXAXnYQMh5EyJHhFLB0K/TSU27UUAV2PZ1XNPV0MvtNXADjvjZtVReT7+
   ohtzZ8+Bxilf3am93RrkYuFa2oamyw3lOuznoTHr7iBsw1/XKylGmEIzK
   vCCPsS+bKyxEtq+wZx37OQ6WnY30Ei0rg+5N01Hc8/2Jrc/sWAr6P7u/A
   5KZ4haiDpnchh6S6WXyRDxorkPCt4XHTBVNEjmlRLW4gyuq1Cv2iUu2Fz
   A==;
X-CSE-ConnectionGUID: G3e73Kz7RU+8EFzCbsYj8A==
X-CSE-MsgGUID: PltqUWTbQXOqfPBaUNIH1g==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36246579"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:38:28 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:24645]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.61.172:2525] with esmtp (Farcaster)
 id b115da8f-6fe8-4b1d-9404-416013d2389e; Tue, 8 Dec 2026 16:38:28 +0000 (UTC)
X-Farcaster-Flow-ID: b115da8f-6fe8-4b1d-9404-416013d2389e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:38:27 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:38:26 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 0/7] RDMA: Introduce Completion Actions
Date: Tue, 8 Dec 2026 16:38:11 +0000
Message-ID: <20261208163818.18476-1-mrgolin@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Completion counters let the device count completions on the QPs a
counter is attached to. This series turns them into one type of a more
general object, a completion action: something the device does when a
completion triggers it. A counter increment is one such action. The
existing counter ABI keeps working, since counters are now created as
an action type on the same uverbs object.

On transports that complete requests out of order, a counter only
tells you that some requests have completed, not which ones. So on top
of the QP-wide trigger we let a work request name an action directly.
Enabling WR triggering ties the action to a PD and returns a trigger
ID that work requests carry, so the action runs when that specific
request completes at the initiator or at the target, optionally with
a data operand from the request.

We then add a second action type, memory actions, which write the
WR's data operand into application memory. This lets the target tell
exactly which requests have landed, without polling a CQ.

The last three patches add the EFA implementation: the device
interface update, a small admin status fix, and support for memory
actions and WR triggers.

The rdma-core series is at:
https://github.com/linux-rdma/rdma-core/pull/1865

Thanks,
Michael

Ilia Kolominsky (5):
  RDMA/core: Add memory Completion Actions
  RDMA/core: Add memory Completion Actions to resource tracking
  RDMA/efa: Update device interface
  RDMA/efa: Report the admin RESOURCE_BUSY status as EBUSY
  RDMA/efa: Add memory Completion Actions support

Michael Margolin (2):
  RDMA/core: Rename Completion Counters object to Completion Actions
  RDMA/core: Allow work requests to trigger Completion Actions

 drivers/infiniband/core/Makefile              |   2 +-
 drivers/infiniband/core/device.c              |  10 +-
 drivers/infiniband/core/nldev.c               |  12 +-
 drivers/infiniband/core/rdma_core.h           |   2 +-
 drivers/infiniband/core/restrack.c            |   3 +-
 .../core/uverbs_std_types_comp_action.c       | 289 ++++++++++++++++++
 .../core/uverbs_std_types_comp_cntr.c         | 172 -----------
 .../infiniband/core/uverbs_std_types_device.c |  76 ++++-
 drivers/infiniband/core/uverbs_std_types_qp.c |  52 ++--
 drivers/infiniband/core/uverbs_uapi.c         |   2 +-
 drivers/infiniband/core/verbs.c               |  12 +-
 drivers/infiniband/hw/efa/efa.h               |  38 ++-
 .../infiniband/hw/efa/efa_admin_cmds_defs.h   | 111 ++++++-
 drivers/infiniband/hw/efa/efa_com.c           |  10 +
 drivers/infiniband/hw/efa/efa_com_cmd.c       |  73 +++++
 drivers/infiniband/hw/efa/efa_com_cmd.h       |  31 ++
 drivers/infiniband/hw/efa/efa_io_defs.h       |  26 +-
 drivers/infiniband/hw/efa/efa_main.c          |  10 +-
 drivers/infiniband/hw/efa/efa_verbs.c         | 272 +++++++++++++----
 include/rdma/ib_verbs.h                       | 112 +++++--
 include/rdma/restrack.h                       |   4 +
 include/uapi/rdma/efa-abi.h                   |  15 +-
 include/uapi/rdma/ib_user_ioctl_cmds.h        |  72 +++--
 include/uapi/rdma/ib_user_ioctl_verbs.h       |  33 +-
 24 files changed, 1075 insertions(+), 364 deletions(-)
 create mode 100644 drivers/infiniband/core/uverbs_std_types_comp_action.c
 delete mode 100644 drivers/infiniband/core/uverbs_std_types_comp_cntr.c

-- 
2.47.3

