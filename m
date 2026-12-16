Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409959;
	b=Mp6xg30To+tpQ7lqFtymg3iJnBOhDn9WfvogZwZ0XqQZKL4+AFdwOXg3dFPNe2NYHnbu
	 BJ/E8zer4sVK1tYXOHzPqcx2Y0ed7uyLFfYo3A067QD74bbUfxYqIq8syAyX7/frbUgnu
	 zmvbrlqs72EhytpuO2T+hMouedtWyRie3qLwSZDIjnC2BZzRHijNYxqq0+aNpslImu7sV
	 +uNjE7y7mNdqdX+Hn5vcYRaBAkB4sWXIX0WM15LEpsQJh8Sz+AvVtd5d+fVGLM5A3hqHr
	 gN/whZpmnzvcTDRhBLgphx/gqs5JVWH0S9CeH4MJ2ul0YA3QrvSKalRzqXlo20egQcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cuIofdot+mh5FTrsSQdVEBJWlpQnAadBAPXarnoL7k0=;
	b=3IDTew5tdfQ6xNYmro99WM/PM181XFoJRtDFP6Z+HX2af6gGCJIiaj2EDesb0EQCjyW+
	 Wcw+Ckqi44GNcHEbg7eShON/HFd/M8ggkjGpeGu/3J0Mik36XLlBwLVZjiJfSpd4UrBx7
	 qp8ZQZbQKGSiPaqv7URkYDVVP3XzMOEbjf8ppum0shiRRtdVG9DPN2mcpZHLSgNmISvpW
	 ddphrsNS1RF0oiZOAeNN986mlk+NcMppXuM6cqsV9/jGwRbSUFVvPQ+ACBXFF68q7EQLx
	 mza5dsHJHR7jWdy2A3ihcYLfCXIORuEWTgx7i2gQKUoWa7cuMm/IgoUxUtm7oEDtj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=enNyhaXZ;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AAD606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=enNyhaXZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797409959; x=1828945959;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=cuIofdot+mh5FTrsSQdVEBJWlpQnAadBAPXarnoL7k0=;
  b=enNyhaXZvhH9BP0GcbjVohbd1ls8GqfqZfZvFqVlqmVyx3WAsT4WoLls
   qCBWRBMCqxIvvK+IQKjdKZQKwsMd4WVKDcOOlWZvpnyEzvcYxLEqc3s3v
   MYPWE1oxcg5/ML6d7IYcjVYB+IGzCyOCB2tPHcZk+BJsZNsCjh5ujmtj1
   7N+tmGN6VUhBfXxkuZm8J8QUOZhxKG4r0qjV+vBiUcomGoZYWTsz3UwVR
   vnbnJ47+On7iicx9rwGIbWMSusAhFXF2rqTe8laLrTT8g3e8sdxXfQ6wH
   Zmm18jC/FGypfcreU4qsTFVC9QGkCOg11EIgeJC51iLdPXRgKIq9tdX6j
   g==;
X-CSE-ConnectionGUID: AGGiguH2Tqi55rxCkNoX0w==
X-CSE-MsgGUID: lPiI9/IARFquPgoNe4CKCA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36935104"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:32:36 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:12285]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 64885003-e843-451b-8965-8713be31ae9b; Wed, 16 Dec 2026 08:32:36 +0000 (UTC)
X-Farcaster-Flow-ID: 64885003-e843-451b-8965-8713be31ae9b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 08:32:36 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 08:32:35 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 0/4] RDMA: Completion Actions follow-ups
Date: Wed, 16 Dec 2026 08:32:23 +0000
Message-ID: <20261216083227.6286-1-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

A few follow-ups to the Completion Actions series.

The first patch merges the QP attach and work request trigger operation
type enums into one. The existing remote write type keeps covering
remote writes with and without immediate data, so QP attach stays
compatible with existing userspace, and new types describe each case
separately for devices that distinguish them.

The second patch stops requiring QP attach support for creating a
completion counter, since a counter can also be triggered by work
requests.

The last two are EFA changes. One rejects QP attach operation types the
device doesn't support instead of silently ignoring them. The other
moves the action length check out of efa_com_create_action() to an
earlier stage, memory action creation, as Leon asked in review.

Thanks,
Michael

Michael Margolin (4):
  RDMA/core: Use a single operation type enum for Completion Actions
  RDMA/core: Don't require QP attach support for Completion Counters
  RDMA/efa: Reject unsupported Completion Action QP attach types
  RDMA/efa: Validate the memory action length on creation

 .../core/uverbs_std_types_comp_action.c       |  4 +-
 drivers/infiniband/core/uverbs_std_types_qp.c | 30 ++++++---
 drivers/infiniband/hw/efa/efa_com_cmd.c       | 11 ----
 drivers/infiniband/hw/efa/efa_verbs.c         | 61 ++++++++++++-------
 include/rdma/ib_verbs.h                       | 41 +++++--------
 include/uapi/rdma/ib_user_ioctl_verbs.h       | 26 +++-----
 6 files changed, 84 insertions(+), 89 deletions(-)

-- 
2.47.3

