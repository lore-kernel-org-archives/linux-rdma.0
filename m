Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560627;
	b=wEloDicW8DrZtp2ikg7vEjTUOnMPpUttNKZr85Lgxzkni7+BbMFGOn60/IxtaNuoG6h6
	 nY9Y97ItyMMgju1dVW+4TYieY/I/pIdgbmakfyyL99YMcLQ+3udWXe8EDfQxzLLU1uNyN
	 L65PACulGJVYKk5rVTRxODY23VW3JoIhDYwvWkEiY6tbJOyy0h4eitd8K8JDDvB6Utw0i
	 5rGwotATHlUW9teSh8gkXT6RmJVXsftlyGQMqDQTusVVeCl1cTxK5kC+Egzxm820A6Zzh
	 nkpfX71Wk3GI3fcDZAZwNYREqb5ZPqTpJM5mCH4SJaPViRX954dto6L9HjrVFycjcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560627;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=YMiTD6yI396uQkLKj9CoYXMT+1OYrI53+ixQs42W7SQ=;
	b=zKeeaCV6lCO1Jdlat5q6pGi+FPA6vOuZK9AIBYxPeAf5UYHzBRjPFCI2rHK9ICK2alOV
	 S8tDk3FesL1FLfeGOma4n5pwXcRO563OCn8gqgz0gqnqbYR+th31JXHjFlzjbll7EPmUG
	 o6FbA9Wvg5vEN1zIhLBH4nujptTVizpqXqizYD1pmgdhAULRztBWRsok7TpzA4XC2UqWp
	 t72Nh32zaPoWPER0qKa8MUzb1iuhpUMGa3Hw6FD1sLmRmGjUS8Yzix3MSjWz03vGuBKxl
	 4eNLNTL4aluoUxRnpDayjZXsABiWx+tG+NchPabRmVQbpFOAaLg4cYFk7xxhCLrXn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E65606A32E
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E65606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jrBHZ49THz1cyPt;
	Fri, 18 Dec 2026 10:22:02 +0800 (CST)
Received: from dggpemr100018.china.huawei.com (unknown [7.185.36.64])
	by mail.maildlp.com (Postfix) with ESMTPS id 6E3A740586;
	Fri, 18 Dec 2026 10:23:42 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr100018.china.huawei.com (7.185.36.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:42 +0800
Received: from localhost.localdomain (10.50.163.32) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:41 +0800
From: Junxian Huang <huangjunxian6@hisilicon.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <tangchengchang@huawei.com>, <huangjunxian6@hisilicon.com>,
	<linuxarm@huawei.com>
Subject: [PATCH for-rc 0/4] RDMA/hns: Some fixes for hns RoCE driver
Date: Fri, 18 Dec 2026 10:23:37 +0800
Message-ID: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
X-Mailer: git-send-email 2.33.0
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
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemq100001.china.huawei.com (7.202.195.43)

A few recent fixes found by AI code review or real tests.

Jiantao Shen (2):
  RDMA/hns: Fix potential buffer overflow in tracepoints
  RDMA/hns: Fix SMMU F_PERMISSION fault on RQ inline WQE buffer

Junxian Huang (2):
  RDMA/hns: Fix hung task in drain QP flow
  RDMA/hns: Exit rereg_mr directly when MPT destroy fails

 drivers/infiniband/hw/hns/hns_roce_device.h |  1 +
 drivers/infiniband/hw/hns/hns_roce_hw_v2.c  | 81 +++++++++++++++++++--
 drivers/infiniband/hw/hns/hns_roce_mr.c     |  6 +-
 drivers/infiniband/hw/hns/hns_roce_qp.c     |  4 +
 drivers/infiniband/hw/hns/hns_roce_trace.h  |  3 +-
 5 files changed, 85 insertions(+), 10 deletions(-)

-- 
2.33.0

