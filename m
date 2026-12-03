Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312360;
	b=c/qvemeg9vFrX3DAVaK7mI4BJXXzmbagC8PZD+s9fFZ2zSSPQG61+bhnOCN4Zpm0gmei
	 CNpSr48RTpkPFp1fKXA1oQvr96dHw0zFcaqkMbWqQpsg/uC7JXG73DcvVT223lkgc/vTP
	 jLpSvILJ6ejCGXQKRO+JDyAuF5m33+5KyKjVoe4MuQgmHiiVQL9S9z984YUhXzwymjg3M
	 BjQpQfsm3X5h+hXom6m+1qS2PmCsROj2M7XwcawawIMzkdCnq/sUAJsZde9ClXo2xxknl
	 hOXRdtAUWUf4R6+Iib35CVTxiVcdgN1qpgo9iR+VxYmRPBNcU0VUGcY72Xh+B9pb6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fUHldWRDcr4SrdnWgQkN+VYVuQIoUcILNhxJ92Lzkbw=;
	b=HaloBbGhFq3W/VS9MGUYPYbKUrvAGlMzzuHxpT1nKvQhs8cLxi7Yvzp3PgixDwHnKqOg
	 nCryXnK6yM4zgQ7hUZpUy5sZTkaVq5SzFZxWUJcO8WxpFVYDKO8V8CpCw6x97/oLeF9Xj
	 JIHb0PbauJNb41PPOzPICNwLNCC6SIy/OItX5Kaq76yN9i6zF5Ud9oGuURy4Lagbz5M00
	 B2GgkuWqcg7PZwZVFr9+IVrHdZFknaehrbQWwCibh01RUeTjklJENIxxs55+ZCtY9awO7
	 mIs8G92IQNBipODlHIv2cO6pjj9zkj3ys9xH9sDznDX6xn7RctJJ/fEma70uumaPKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chMfBIj+;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178B6606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 15:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chMfBIj+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso1021004eec.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 07:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312359; x=1796917159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fUHldWRDcr4SrdnWgQkN+VYVuQIoUcILNhxJ92Lzkbw=;
        b=chMfBIj+TDSSvhExuNkiAsvIAuxsBVD91/A/Uqg5tR7aPTqFlRJlNhSBmQXQKI037p
         KHgyIkttC5lmfjOREpssdmBWXVI0vGbOx4KR9SO9w+l+AZOMmWyE7X6sHtIpUoB4jl+v
         V1L4jdk65Q38X3c+IxfZyQcrSLy9g6iN7JLqdpa8hWDkLRdf/oolxwArHlbk6vYKBJlg
         wGbOnUzHACi6r5IrS3agSCmGApT9+uATGcwqNNG03DqTy0GmWiITEMsYV+XMiQq00EFK
         TK0UvQ9pQkONu6P7jS5PqN0121g5f7ELlAUl7GOWGOg71Msbr4bZyFnreficr6kCL0hv
         TqHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312359; x=1796917159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUHldWRDcr4SrdnWgQkN+VYVuQIoUcILNhxJ92Lzkbw=;
        b=vgI67FsFX+X0WhpAxT2ufYECEjxvIZ5WaNa4P3QbUFpckGWOU4ZY++9jtCirDSMWW0
         D6QSws/OrQ4ZrzdXmVFn296sAuz+FX8V+huhvmp/PoJvpMcMBBy7CnO2ohbZS+2UXAaO
         ZN5DwDVtnJCRiL5TOrwZc0oKo0BBsJmwK/IhyI9ETz3r2lyJ9SrO39e0uzF92Nh5+fmc
         xn1G/vMsqtQVjnmbWJGa18nuzFWPOWz16fpHmCpnOk6IQR5jyCn7TFrawgJbOsg5iC1q
         swGhBhqC3CWpc0pR2F4CknSqgHSJpsd6MTf3IXYkQAzeu6phfa6p/5vjz7aocCASHavs
         7Bsg==
X-Forwarded-Encrypted: i=1; AL+hErF+gN5/AydiyrhC4g+kmZWWlEhy/7jzKGjvB+S17HRnl2jEFeJgYdthKC/o4xJSGiqJhN7j+MD6975S@vger.kernel.org
X-Gm-Message-State: APuU4Z8y359xCmqqMRCgnDAollRn2jiNdDDUysPiNGjpfosy6LuHd1lB
	ohEu+fKsWlB+UHpzgE4NjbXqIyDrROCqHt5v4UACN5D6p7tW/BXmyucF
X-Gm-Gg: AZFdTZcD/9s+nHlRNvnI36OxZ6Vs3BPDeRzNrpBCauhBb4H4UiUCgCkkz8t9Bu4tU+F
	lXTjTYFqe3+ypoecpZ7bo+8nJTnqwCSpZpC1h0W9clsFJqZOa2e+1mb+qSFzsVpQItOxzhpCf5c
	OykdyKXOz5PA1DII1a8ScHjec1/RI9QigTkHYhdZSiSQ43LcrXvWew+UF/dxvPRVgFGYE6A5j3s
	guBPJcN6R8y/AW5Kj3i7SCDNeCnt8EGXEcvq91XJrlY1Qg0AjNMxo+u/8Qmx2hVrOpvyajiW7XN
	2HWM476m/hjiINroN3uxcZhZJhWvbaaMA2R/u0F3StVWUJniEM/cFSw69pTu2EtnhBm/CmhykYD
	Hbor6jqBfYSUgT8l2HPeJbnYma+ItrxQEDytpaTfECbg0T4+qbZejTd3XMGn/qse3NTMJs8c8dL
	ZhOqUYrQeyiKunH+5w9N06J+VWKpiA/xodQMURzJwuZgqJGusQp3V3nO4m2snIgqKTNB8xMjtod
	sm9wYg79mw8pELv4fvs1MN7TPIPqhN69KhPPgju3Y3Hrzi+eilWnuK1tP0YXpObYrRQrfX90xCF
	P0YvKoPJLEccUmkW6OJJ64g0s0zamUP7xVZUNjlXjBHUnXLexdwu3ySDOLBegxmjBc4Y278fXi0
	wnWQGUj55fhEmh/GZbg==
X-Received: by 2002:a05:701b:450d:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b558384c12mr39305119c88.33.1796312358879;
        Thu, 03 Dec 2026 07:39:18 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:18 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 0/4] net/smc: stop a silent peer stalling every server handshake
Date: Thu,  3 Dec 2026 12:35:10 -0300
Message-ID: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

v1: https://lore.kernel.org/netdev/20261202131243.664308-1-ermenson.sec@gmail.com/

v1 serialized per peer with a mutex hashed on proposal fields. Mahanta
asked what a duplicate link group costs and said he would rather see the
exact fix. The Sashiko bot found the hash reading the IP prefix area as
a gid for an SMCv1 proposal. v2 drops the hash and takes the exact
route.

To answer the question in the archive: a duplicate link group is
harmless for correctness, because the ACCEPT carries first_contact_local
and the client creates a matching group, and because a group at
max_conns already makes the server create siblings today. It is not free
in resources: lgr_cnt is a counter and not a cap, and an idle server
group is held SMC_LGR_FREE_DELAY_SERV, 600 seconds.

The series grew to four patches because of the bot's other point. Patch
4 takes the whole of smc_listen_rdma_finish() out from under the global
mutex, including the first-contact ADD_LINK phase, and a joining
connection of the same peer can then block on rmbs_lock or
llc_conf_mutex with no timeout while holding that mutex. Patches 1 and 2
bound the flow it would be waiting on, so they come first. Patch 3 fills
a new link's peer gid and mac at creation, which patch 4 needs because
the new match compares them before the CONFIRM arrives.

Patches 1 and 2 stand alone and fix the High issue the bot raised on v1
as pre-existing.

Ermenson Junior (4):
  net/smc: bound the SMC-Rv1 add-link rkey exchange
  net/smc: check the ADD_LINK_CONT send result in the server rkey
    exchange
  net/smc: set a new link's peer gid and mac at creation
  net/smc: drop smc_server_lgr_pending across the CLC CONFIRM wait

 net/smc/af_smc.c   |  46 ++++++++---
 net/smc/smc_core.c | 191 +++++++++++++++++++++++++++++++++++++++++++++
 net/smc/smc_core.h |  21 +++++
 net/smc/smc_llc.c  |  58 ++++++++++++--
 net/smc/smc_llc.h  |   7 ++
 5 files changed, 304 insertions(+), 19 deletions(-)

-- 
2.43.0

