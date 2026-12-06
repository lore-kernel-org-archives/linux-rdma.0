Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590461;
	b=bJqVxTGWGol2wU3TMiq1gNC7K/Qs/U/SHdHfwliOfWZC2Es+tw0rypoEs81Z3Ts3FHQD
	 pPx0Kxk7RrLWY/x3GI05nKOpvt40laxZlPlRGXiSWeSM+fwWYGpfl5xeA0PPjHYlvBCfN
	 5ucgpHV4jVV4XZun5ZBfnLxRKxwRFoJh6BQw00AdjypkTNDIosCVHmf7cbhIMSsu0aTad
	 /eNT5hdSJGrAn1h1YaCcxeLSn74I7jO2xQzzitxIYfo2IizbDT04rgA3DuZxkEorhxZC3
	 Qch55pMpItahkteHq0OPkI/MzYHdLXSyABBsmvfpMP1obTa7wq9Fk0smiFhqYN37GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2GCRRnzHUPeEqtP/zvZTHW1hdOQx3dh+12SaP+Ts4WE=;
	b=jc5QIaoYCJkscFcYo1nDx7Nm6Uue9igIk5f54/FiUpKHQa9K5xSenB1rE6wC1L6AS79/
	 ja+tn/ckWbxCKRTOiYy0oHjnaZp3PmOZCn1vjbIiIDKUX9Kz8NFjsYPc5kDRCyvpwDLLO
	 fvv+53AMgkkDS//q+4qnNVFxGHDMLmD9BLp9dkydjh0swRw8AbPNHdqtbPTA3Qhz1l+pp
	 HTbhvAD92aa8IBcyFhhv9jpbQBkJdWSLAqmGqZrl+eAI2LTYWdy/+/7qysueOmgd8z01/
	 AyeTxHl5ZYf3S0NMDJqScOpoOgeOGaSe5hZZ5iWFAhD5jnT9WzGtGwWNxRLjPU2+q9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=trVSeVeP;
	arc=none smtp.remote-ip=209.85.219.98
Received: from mail-qv1-f98.google.com (mail-qv1-f98.google.com [209.85.219.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9576606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 20:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9576606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=trVSeVeP
Received: by mail-qv1-f98.google.com with SMTP id 6a1803df08f44-921d253bb28so27496946d6.1
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 12:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590460; x=1797195260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2GCRRnzHUPeEqtP/zvZTHW1hdOQx3dh+12SaP+Ts4WE=;
        b=trVSeVePULF4Wp9GNZuIANh+hjiVAKa5IOXuo1T919ye/YsJPeUNxYz4oM2FC7p08Q
         DUEsVO2TAzkI05DsOG22OEfpD1vAZH5CtIWbsUKYLUzj/JNW80Uh6i4F7AKByzXUFsRl
         iQM0r4fhxooYgSjwiHumXwXbXfkldEqyfEQMhT5GqZdOwrdrbM9U/tJyMGsdeO3eCU2u
         mFT+tvYeESAIJUWAyY5L8wdAyjqvXlLKuGnxq9g1sCYVhIGRDjRyYIefNSVlwn3LqMQ8
         0hZru/3nVwgX3JzjwUFMbb84Jg1Xhid5RAI1wCV3lOd8EenQH38dGnpTB9/tG/V3WXdb
         wflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590460; x=1797195260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2GCRRnzHUPeEqtP/zvZTHW1hdOQx3dh+12SaP+Ts4WE=;
        b=y1yEcSbpKbakCea3IOnC9U9KGi26Y3B5K7jWBTwIVexF9Diy6f9Xw07gl/6z3BGdLt
         pu8fLx+3n6jTYayq+fyQ4zAKdDNCq3zoakunASzLAxErI6w7g6xLxXm19aGaPnVC+7cE
         X6GnzX7gNT1t2RCoCSKt7B0OA157RV8qKsbfI3ll8VexeokKf/mYPlL/sNFRe+dQDTEr
         p8Hs5b2HpmaCQeBsM7QFuiQ56mox62hOBk8epAJttpVQfq+6uRjb41h//ngKm67GRfhk
         LP0Cqs8+rHh72GUU6+LtkOiVWpCvDyvEl8k24/TjcaoZbGQKTFtkbkkf2RxL/WEjK9Gm
         UoRg==
X-Gm-Message-State: AB4q+uHdPIWnmSt2ruHbghETv/EOPcWTAJZTihJbDRyKxtak6D/y+6mT
	v49vPoNWQ9mvomReEANMSx2WIJrTvGmmTIVBFifSN1Z54gmYGVexQlVfMaSRfufl/FPTP1uXNuW
	ogRQmF3tNK+7FKi280hS9wCsIUZMYquVfuaC+
X-Gm-Gg: AZFdTZd+jWzi7GsrvfmSQFTCE20mXfruqiqZgD1kGJPEBDTWv7R5HWYWgRnScc5eRHN
	W9/E2GTYW717m7DIKBn55BSGpxjPbcl18GbpT+epcXwnqiqcjUBoPo5tlVLl9Gt3PDJja9Atd8e
	0LeZ9ZDndygTIObz0qYFmsO1x3l6wWztZX0M5izhDlbL710XV+bnZ0lesfP7rmHVeH3K0m2a8dm
	CNR1GrdRNmrOkSdP7Mk+54EjqRy6u4Xve7ni6DOure7O2VXmWEF7Jf3925UNxYI87M4TpUlJBhh
	xIbs6it44kFU/FwA2AtLGFX5z4a7eXitIfAAw3iF9+vMKdBpZuLeXw6VgxKfA3HyRabzVAx218d
	fdSsNKdDywbPAFOqHlHNGwaBhy0T/e3rRxKXzcjw=
X-Received: by 2002:a05:6214:62b:b0:921:dcec:e038 with SMTP id 6a1803df08f44-921e24678c1mr132623696d6.28.1796590459684;
        Sun, 06 Dec 2026 12:54:19 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-921dedab061sm581956d6.2.2026.12.06.12.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:54:19 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 010993400CE;
	Sun,  6 Dec 2026 12:54:18 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: linux-rdma@vger.kernel.org
Cc: leon@kernel.org,
	jgg@ziepe.ca,
	Potnuri Bharat Teja <bharat@chelsio.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Michal Kalderon <mkalderon@marvell.com>
Subject: [REPORT] RDMA/iwarp: driver route lookups can pick a different ECMP path than rdma_cm
Date: Sun,  6 Dec 2026 20:54:14 +0000
Message-ID: <20261206205415.1018938-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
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

Hi all,

This came up in review of "Spread rdma_cm connections across ECMP
paths". Leon asked to track it separately, since none of us has iWARP
hardware to test with.

rdma_cm picks the egress netdev and ib_device from its route lookup in
addr4_resolve() and addr6_resolve(). cxgb4, irdma and qedr then repeat
the route lookup when connecting, with different flow fields. With a
multipath route through a nexthop group, or an IPv6 multipath route,
the two lookups can choose different nexthops. When they do, cxgb4
fails the connect with -EHOSTUNREACH, and irdma and qedr program the
other path's gateway MAC.

This happens without the series, per destination. With the series,
rdma_cm hashes the CM source port, so it varies per connection.

Replaying both lookups with "ip route get" on a host with two-way ECMP,
treating each port as a separate adapter, 93 of 200 IPv4 connections
disagreed with cxgb4's lookup. For irdma and qedr, each destination
either always agreed or always disagreed, and one of three destinations
disagreed on every connection.

Series and v1 discussion

    https://lore.kernel.org/all/20261203234720.2428689-1-tmenninger@everpuredata.com/
    https://lore.kernel.org/all/20261203201026.GB31440@unreal/

Thanks,
Tim
