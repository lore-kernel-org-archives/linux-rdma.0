Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400082;
	b=Rib7Wp+jjrzYfVb2qdsrGFicxw50C26MMwj0eQb2ds5OwyQYV2oX5hDSpkKTfm5erBGt
	 nliD4BQf5ky3u+dkqLOP6TdORLdrhY777IQR0A6XFtaeLQpz4lBIi+C31Pyi9AlZ8Ymqb
	 0QkNGDZCmaBiyIvACW7kdjnUkr2EO9AtEH9xarR5Dc/4FX9kulyFK9CZ/EWfiJmWfQo1W
	 JGc4Wu0QszMXPK4jnJSa/qii1ygI8DfiBeJp4+fkRp57newTyLDoP1K28w5gxU/Pdw77Y
	 0oYlTMPlUJ9w5nhhm/7wRHBz0YjGGenDuIgfLyHRGm0cwocGaWhB+H+Y1YftLu1EtZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400082;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
	b=d7iWCTElAtXU8L6OjUDs0K1bgk0w+umqLYjvFrFAgje38eEmYkgRuqjCLCWnTYTT6uyp
	 yLu8GB9AHOMDsfZFayD+9D2qHyKL1fwpPO+z3saHL4vxKk+Z0PBKPpM0J1+fm+UsXXJ7y
	 3bP90bN55e2yyI27yasHXLvV28HcovG0k47YB/2q+5NGZE8OPOGv6q7m/3zC2vlSU5Ypu
	 hrWOy0PuVLAn6I3+2vgwFk+fhGOPlaa5sqotn5dbEwascm2YIvXFocCQ1QiIxwj5tApcP
	 yrUJwR+8crA0sefVzEKFo0nK3TYYy9eIHFU5KkkobgpzvUfqdYaF3LQnSuIxX1ZuOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DbefRje7;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AA9606A322
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 16:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DbefRje7
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f1a4443407so7517465ad.3
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:01:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400081; x=1797004881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=q1hWIMIzq7JXsYBaperMcl9M24u9ff0jyDVjhGKFUGphLWRYniDQgF8TVe+3+Wsp8X
         6955n4r+UxSu06pkfOsifCm6ZSH/IVLOMyl8OnWGHS31KszZobFPxePSD7xNRyyEwhiV
         AMzgeksJKpyTs3GL85yFXT5ST6pdoZOYgh0quJmfCOygeMS2s8268kMRhDhqocxvRzar
         XnORfiyPl82uiDN6LTmyqG8G+11unQFzSudclvVPT1mgDY8Bok+n40zG/Iqrj0FXlQCH
         TrbWK0za4C557NbfgexSDgT/bnY24nGusarrkSehoL88f/6CtQVk3tNBRFCceQHvFevc
         luXw==
X-Forwarded-Encrypted: i=1; AL+hErHcliMsnzvY57zORTzYAPkPrItnhNCIxHJyi6fvAnuDLUgzuEXhLkxv1rMUG9UrokevEL2cK6MVqw/S@vger.kernel.org
X-Gm-Message-State: AB4q+uFZuOz6zzC3oMo5ow35qJDadmrMDDxlKHz2TsjT9OlPvV2kJ6HT
	50iCSl9JGHoXWpjJ3ya/5E/5acxu2Fw1BEseG3G9Oi4sP6gCkYIvMbfM8nJ1scZsCu9PkAJ2rpp
	eCYkz+ljOopLutBX6vC82v6Hi66fcdz6ERHbOajrSXwNvF2mQV5T7Sc76/xwUcqpWPfqNu1mJ8k
	FF43+KS19HXH0RQZvxi9vxOvbBQP+oFIWvK/dalBjSlv9h746F4gbicnK+wSNKVxXYTQUWylt/E
	nuHM8zx6uHtp4iALQ==
X-Gm-Gg: AZFdTZcuSDQ8rSaCdrnTmMF4bPs1y1RI58EN7xwmTAqKohrS8xNkjWLucYNsxFu4gJK
	uHjI7u5OB8nxi2jx966BhDNC5O1EU4J7BPX22CzriOn90rw9nQT1OXey+hZFmnmBUArCcoOpasZ
	wLMxqg5O+2pe6jvTp4eGZVIHrQKnJ1JzR+KsoEJMmTnZgBH8OAoneuv5Gic0KCapcNMU1FRhNd5
	qzYVdGkHXPvhpTuz99xVxOzn/pHNxoIYGJDKmzyiQw8KcMkr+k33UxIWvhp3yCd80n4vxmrmTPd
	kPM21/4t978t4ryZ+/8kbYuBeBQSUw/Gv57R7vTTRqHwJnqQyAgKq1yWasDJ/aQaJiSzUNVl1a8
	TPaKlyZJL2KJvegnQ485oUTPXjWVKGWLy7Q4qFM1n8wlyajr4ZnExHNgUbUjf/yA02UIneC7nwN
	fSHvc2qJ1aNjcfIqdz2qb7UQ/v3uDUXZzaTa0s
X-Received: by 2002:a17:90b:50:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b5e060527bmr1749397a91.27.1796400081041;
        Fri, 04 Dec 2026 08:01:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5dfeb991csm834639a91.4.2026.12.04.08.01.20
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:01:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67a781c1069so1793203d50.1
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400079; x=1797004879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=DbefRje7Amj49EMKtTE8Pd30zzBLTrRvOgAlQ5EfN8xExUatDDi4PnozPsiTY3YY8G
         6iKNK9Q99zDXTuCyUgUL6v55PU5RubXkU4y3erxzyV9QOA32cgJ34dMYpreSVKfIzSd6
         WfAaXgORVZDvxChVveueamy2xHypKrRD2GRyM=
X-Forwarded-Encrypted: i=1; AL+hErHQdNoAwSiqBj51W6+31+o7ol1RtTz4Z3Fd5z23aikFxcXP7BdmOCmJTN0/ObDb6T3TkEOedtxe4vAv@vger.kernel.org
X-Received: by 2002:a05:690e:4007:b0:67d:a4e2:eccd with SMTP id 956f58d0204a3-67f7247cc0amr1426342d50.101.1796400076065;
        Fri, 04 Dec 2026 08:01:16 -0800 (PST)
X-Received: by 2002:a05:690e:4007:b0:67d:a4e2:eccd with SMTP id 956f58d0204a3-67f7247cc0amr1426262d50.101.1796400075384;
        Fri, 04 Dec 2026 08:01:15 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:14 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 00/13] Add BNG_RE control path verbs
Date: Fri,  4 Dec 2026 07:47:52 -0800
Message-ID: <20261204155249.1002019-1-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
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

Hi,

This patch series adds control path verbs support for the bng_re
driver, along with the corresponding bnge driver changes it depends
on.

Fast path verbs depend on a specific HW resource configuration in the
bnge driver, and work on that is in progress. We plan to submit fast path
verbs support in a follow-up series once the dependent changes in bnge
are pushed and available in the rdma repo.

The corresponding rdma-core user space library patches will also be
published shortly.

1) bnge: Keep the RoCE MSI-X minimum for the MPC vector
2) bng_re: Add RoCE MPC infrastructure and xid manager
3) bng_re: Add support verbs
4) bng_re: Add ucontext/mmap verbs
5) bng_re: Add GID verbs
6) bng_re: Add PD verbs
7) bng_re: Add MR verbs
8) bng_re: Add CQ control path verbs
9) bng_re: Add SRQ control path verbs
10) bng_re: Add statistics verbs
11) bng_re: Add AH verbs
13) bng_re: Add QP control path verbs
14) bng_re: Register device operations with ib-core
====================================================================
Changes from:
v1->v2:
- Addressed Shasiko review comments
- Removed bnge MPC ring reservation changes from this patch series
  and respective bnge changes sent as a pull request
- Increased bnge RoCE minimum MSI-X for the MPC vector

Thanks,
Siva

Mohammed Faraaz (1):
  RDMA/bng_re: Add AH verbs

Raqib Jones (1):
  RDMA/bng_re: Add MPC, XID management, doorbell infrastructure

Sachin Holla (1):
  RDMA/bng_re: Add GID verbs

Siva Reddy Kallam (4):
  bnge: Keep the RoCE MSI-X minimum for the MPC vector
  RDMA/bng_re: Add ucontext/mmap verbs
  RDMA/bng_re: Add CQ verbs
  RDMA/bng_re: Register with ib-core

Suresh Rupanagudi (3):
  RDMA/bng_re: Add PD verbs
  RDMA/bng_re: Add MR verbs
  RDMA/bng_re: Add SRQ verbs

Usman Ansari (2):
  RDMA/bng_re: Add support verbs
  RDMA/bng_re: Add Stats verbs

Usman S. Ansari (1):
  RDMA/bng_re: Add QP verbs

 drivers/infiniband/hw/bng_re/Makefile         |   16 +-
 drivers/infiniband/hw/bng_re/bng_debugfs.c    |  341 ++
 drivers/infiniband/hw/bng_re/bng_debugfs.h    |    2 +
 drivers/infiniband/hw/bng_re/bng_dev.c        |  342 +-
 drivers/infiniband/hw/bng_re/bng_fp.c         |  310 ++
 drivers/infiniband/hw/bng_re/bng_fp.h         |   14 +
 drivers/infiniband/hw/bng_re/bng_fw.c         |   15 +-
 drivers/infiniband/hw/bng_re/bng_fw.h         |   34 +-
 .../infiniband/hw/bng_re/bng_hw_counters.c    |  296 ++
 .../infiniband/hw/bng_re/bng_hw_counters.h    |   89 +
 drivers/infiniband/hw/bng_re/bng_mpc.c        |  565 +++
 drivers/infiniband/hw/bng_re/bng_re.h         |  276 +-
 .../infiniband/hw/bng_re/bng_re_mpc_roce.c    | 1867 +++++++++
 .../infiniband/hw/bng_re/bng_re_mpc_roce.h    |  161 +
 drivers/infiniband/hw/bng_re/bng_res.c        |  467 ++-
 drivers/infiniband/hw/bng_re/bng_res.h        |  353 +-
 drivers/infiniband/hw/bng_re/bng_roce_hsi.h   |  332 +-
 drivers/infiniband/hw/bng_re/bng_sp.c         | 1942 +++++++++-
 drivers/infiniband/hw/bng_re/bng_sp.h         |  390 +-
 drivers/infiniband/hw/bng_re/bng_verbs.c      | 3351 +++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h      |  368 ++
 drivers/infiniband/hw/bng_re/bng_xid.c        |  126 +
 drivers/infiniband/hw/bng_re/bng_xid.h        |   26 +
 .../infiniband/hw/bng_re/bng_xid_allocator.c  |  714 ++++
 drivers/infiniband/hw/bng_re/xid_allocator.h  |  106 +
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |    2 +-
 include/uapi/rdma/bng_re-abi.h                |  110 +
 include/uapi/rdma/ib_user_ioctl_verbs.h       |    1 +
 30 files changed, 12520 insertions(+), 109 deletions(-)
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_mpc.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid_allocator.c
 create mode 100644 drivers/infiniband/hw/bng_re/xid_allocator.h
 create mode 100644 include/uapi/rdma/bng_re-abi.h

-- 
2.43.5

