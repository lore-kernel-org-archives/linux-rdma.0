Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975246;
	b=Oe/mmlX+QEpFSjp2nl/706aILZbk72uJqfRrLpwM/GGswpC0kQRM9RuNSAa+MMNZOEia
	 9id1j1SWgVlxVzNeVHHjwuFzVPz8ehr0QZyp2LvjXyV00VUdAqCmW18kBUFPXu1fjRTXe
	 BkEDD/0PE/YvVGzN+ykgHYGAyV+Mm9guXBNA4J+6R8fUkAc7Wd4FQMTG/tgmZVXUacE/r
	 9r/8epMgVxnYP805vOn8h7YjvzwJj53rNX5ghEv/cLukwhoLmb6GBlJ1wI4qG01o9ZgD6
	 /CddaSwmUO/L8LKi5+r3JLFExZ7XPgmem9DGl/Zi6BIzI0VcT87jyQBcBn3sm6jJixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975246;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=9pXtrPBqCdxDpWVoQPr9XOejOPxwuxphNwCyRyvidpc=;
	b=AZYsjmtQa0USvvKc57GfHeJDAQMdRKARuDGnrxb4r8kLRwmI7gixqomjxEi5OYWtWfpT
	 x1+p3pDV86x4tv/KqUt80UZkKZS7vq6ALcBZwCQXj8nbl3tRvwHUVpESMZkq2C8TLIec3
	 +FjYA/HN82Miw+HiLArBr4jsOt+6gB5L8VS7kFe/W/94sPaR16IG2EAOzjyzZccdtkqIZ
	 CXoh5Fch0/ZOY+gwL9NlTB7SLxBOhNt+pXYckZlgH32BNV+51jwIuH0IetHOYjHUCTFRm
	 C8hFsWZQgt1b0ggt/CCkqpUYON1r/AgsxrAwVbdyVRyuAq3U7cW8kO0Yu3nT6oK0NRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UgjzJMgA;
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3007606A686
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3007606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UgjzJMgA
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso10023377d50.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975244; x=1796580044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9pXtrPBqCdxDpWVoQPr9XOejOPxwuxphNwCyRyvidpc=;
        b=e26WUQCAP6nvSfbSbNebgSn/fw3wJ9ZRbjbfQnYkZ7QwHAmwWn/T42Pj+0burfeYBp
         s/uxaq0/WKlXkLq0Xar8QL47q+X6I9eOJs8NQ+XYn2hdqZuav/Z/DS7urH66MjUFfyW6
         Z9zml8OL2DkKDuQS8Hfh86B/p1X4vjPSDfjkL3V2ChOh2qU4p91Mcbgm7Lm7ePDHKV3F
         VgBUZnF/692ewEYoFklulGk3lE4TgdTl8o2DMg9uxDEJB9LajkAUKHjmc41K9pJoKTy4
         1lXauhGNrb49gkQW0L5lshTmzvdz5dgX8GiCPGqYKLoqxNlwyFvkt8CJ85B+IFtQkmnT
         rYGw==
X-Gm-Message-State: APuU4Z+jWFz1urIYQUnlWJxE2P6G7GXws+tx2bhd544NIpFxxkgEql5a
	CR4zysFGMPkaEOpALdnKD9ncwbddmi8nlMe1CyLSvImLAlCQEEqVGa3p3uMziFwO2QPt+Vj+u08
	qbvkrjO+7f1F+0N72NYcTFEkmu+Il0xOcLi7t8VT7CEr6kQ56mNYLRUQxjjkVwttH/6fpfhER6c
	VQQ/gK5O4/orO191JtuMeXHjzlkeF494M+EdNQKDkCdqdOs5uY+Yp3Fo9fm8TWAPtbGqYz9mx3C
	N1umgvb5dN/UoWyPxjC
X-Gm-Gg: AZFdTZe+wMe3dumbfhzZcCiLPkwkSM83QP8ZeTcUG8oJx8L/n94VMThFG56tixzVUFH
	BpV+YBSG40GGzcbjdzmWZ3qUabG4cAZMmoq9s586iJE+6NhnDvGUQc9me5OfOS2dO55zvZeaSWL
	v7ZEvbCktwjjsNMOfmfDOMMQMAUCKuldhraC3yeVMdM4/JtIPONVfN4ifn03lqWYG576IWBOawy
	37OLg3x8xpg3px4TM2PW+Cjc8NoIhtDQwTAP3GzjctWF3Li542srIDN+AEy1JxJiIGE7jo57otd
	p9K23j78YJmLmqVM4q+Ej9Q/oDrtKzXs63qalAx6gSmOys/4cJ+ni2ST7XnCk0Hpv7l+kWO5EcV
	iORPHsQsYiLtMbenI5OhOhCfO6HXjvcI42lRCywl7jsPXbPZFtmK5WLSpNJlhMEQ3QBAapFnl6G
	9UgHwijafUKg6/u7+bmj75JA8WlXr+TcvqySaY
X-Received: by 2002:a05:690e:4396:b0:67d:bdcc:4242 with SMTP id 956f58d0204a3-67df448bc28mr7209152d50.68.1795975243543;
        Sun, 29 Nov 2026 10:00:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df3376822sm214585d50.30.2026.11.29.10.00.43
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 10:00:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so12611786eec.1
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795975242; x=1796580042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9pXtrPBqCdxDpWVoQPr9XOejOPxwuxphNwCyRyvidpc=;
        b=UgjzJMgAda1MmUOl1+J6JdwcAc+QYkHAjnV9uL7je+x1lcAn0rTXEA+HS+oAaGS40+
         xJ7VioIA6AekWcfNSrBT4Daj3/V+jy1kIgy4Qm0Jh3m579v5FwFDSdbHHnEO/I6lWi7a
         dchg+mFO3mVOzjWzNuce78xxla9cDy4sujM+M=
X-Received: by 2002:a05:7301:259a:b0:36e:800a:71fe with SMTP id 5a478bee46e88-3856c4b844cmr30435270eec.1.1795975242021;
        Sun, 29 Nov 2026 10:00:42 -0800 (PST)
X-Received: by 2002:a05:7301:259a:b0:36e:800a:71fe with SMTP id 5a478bee46e88-3856c4b844cmr30435236eec.1.1795975241369;
        Sun, 29 Nov 2026 10:00:41 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm80559650eec.19.2026.11.29.10.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:00:40 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next 0/4] RDMA/bnxt_re: CQ and QP updates for app allocated queues
Date: Sun, 29 Nov 2026 15:21:01 -0800
Message-Id: <20261129232105.358484-1-selvin.xavier@broadcom.com>
X-Mailer: git-send-email 2.39.3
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series has two CQ updates (CQ overflow detection on P7, CQ
coalescing for depth-1 CQs), a cleanup of the PSN size and QP HWQ setup
paths, and support for requesting STATIC WQE mode per QP from user space.

Please review and apply

Thanks,
Selvin Xavier

Abhishek Mohapatra (4):
  RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on FW
    support
  RDMA/bnxt_re: Set CQ coalescing max buffers to 1 for CQs with depth 1
  RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths
  RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP

 drivers/infiniband/hw/bnxt_re/ib_verbs.c  | 176 ++++++++++++++--------
 drivers/infiniband/hw/bnxt_re/qplib_fp.c  |  14 +-
 drivers/infiniband/hw/bnxt_re/qplib_res.h |   5 +
 drivers/infiniband/hw/bnxt_re/roce_hsi.h  |   1 +
 include/uapi/rdma/bnxt_re-abi.h           |   9 ++
 5 files changed, 140 insertions(+), 65 deletions(-)

-- 
2.39.3

