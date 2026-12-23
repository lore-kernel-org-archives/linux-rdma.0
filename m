Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045312;
	b=l6qWfveTe8PzDNHtDmb2Q+T6TrxEPnoF0XptQJ9RD/qO+hW5dPouXW0P3L3eA9M+pUGU
	 qkVN4OLsFz97mXS0mxqVFU1AY8Jwv6k75coP8WNL8bcmhLH8xuUyD4CwfaHF+Mn+tymp/
	 iumSfYguLgCZsZgHIr3VDhY5btd6w1Iz1N2huQ7hRAtyL4c2qKAQyS63sPT22PWsGcQEm
	 1pq0n/yBPK3nGHxYdAUm9J0gU3NFO9kFFMNnK66R4giWl3hVbwaysFMo0SG95JoNfOdF/
	 dGAWiFd6UTruLVUe6PWrmFO4nmKLXtVPeNUFkbOzD+PlUYogZp8P7UcxKR80AAl3o2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
	b=q4U+QAkx043I2GB0B4eXROm//Ms1DfR3qexX/AAqrPxbeddIQeizJ7wzzqo0IxVjtCua
	 tUsoRlRoygfqAZ3Y5H4TUUfhem7l/LWsewWNLLUHK6pFjFuAKKJLEzs1VFxYNgcV1fKC6
	 VnJLj4jzcDKzeHvhNmCgLdW7oZoNvgPpXPKnnYI1RJ/JVL5ubbQvs5XOETy2bRRxkqN13
	 3lR0u0egiEpENwDhcmONp7N/uaw1UXQULXscdyZ1hZmAL7ZsrEdO1Rm1fXLKC6m3SZaD1
	 wTRmkJnWzBmpoelumLyZhvBY0ePgYEBYAY1w9NFBn69DrS8M4lIDt3q0EyNPZGFlMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF37606A337
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 17:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF37606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1c00498b961so3350327c88.0
        for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 09:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045311; x=1798650111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=YC0u8ivxvbmBoyDuBj9Koyno0Y32EAt1eTRlv0WFOQXo1JTni0QB9MByklUlSk+dty
         3Y+zVgy4Q+OrGCpAZF6qv9/9ysF/Hd5sekk3eTF8c6TUfKpKM11d1+aZV3u7ddqUO8Vb
         gGxKYtC1NfkqVI7BWCFmKjp9qmCyArCsIQUCf9PNnOGGttgQIyyGUuHu7RkSn13fgzWk
         vN05Byh6WiJ94kJ4FoPzdTBJMngBeBMLG/PZmXcVtiKIODMAqqKBy8Sm8FeQ4i5A4vjd
         zwjBtg1j0f/aJlj7316NoymAsgVUMA8S9eO5t5ldQRnVslrbnm/9y3PoXR1pORSU31HS
         N3Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045311; x=1798650111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=ha1NW9xQzl0oq2NVq4wpS9pJHqMRJVvdgYvD88Xe5gp8dy6v94D5stzPv/UxKIoac6
         wI1CMVVPlEHsLJsG52SyhREG/zgMpACxcftcngcwr0mIs3Noks6oIHH6/gXmHJuUIUhn
         90cZ9ykWd2BtP+Rz08/rTsGSOePbOUHO/k8U5Hpuqil05h1JlRcDo0Xo3M5SajDebFmA
         n5AsYdw1YUrWUnpGH9UQUI+qgIDVJgKdJRCp2H4vhISYvo70rKIM2Xb3B/9NOzUjyBY6
         7DxPSJE9pprpNjbOWZz5vZ4VaVVX+XQ3Ty5I5bWwE25p0sdHQTB0pNnXW2ag+G4+a5XL
         bWiA==
X-Forwarded-Encrypted: i=1; AL+hErG+KnMJZaj1L9nZ/Oylh24kl1Jft1MfM5FSTraCIAxnTtX6PJX22Ms9pyInN0NnZVYSLkrK/sP1TSH5@vger.kernel.org
X-Gm-Message-State: AB4q+uFGBFonTSNX+eU5YuH4eDG54WuR9Lzs+aGNz0HSDKJPkbtmIC4E
	sN/pMK5d/qCYDRp3O5yDGARb0mFEVa/DNwHNDsub9VuEvIr51UlX/Sul
X-Gm-Gg: AZFdTZepvUEAV5zJpBFjE05Fszq3VaBy1rrUWJN8A7OavpqDKjnAfwcl+i8yjdtNJ5t
	wWbYENut+OA2cL1hIpUtzOnjmInGw2TudPYYMBErLuCHxFPaaf4lzthIeIk89fX2V7/CYno0oY4
	yZxRTEZ5Ei+CnUyAXX1OKR9GXbS0MtqpyPB+F7ZRd9jLxMB9i5zldbJCq6cEVIOFh/XWc3cPKVw
	xTCsjphBh5Anh2atb8xeNVGV2l55ZoH0h2Ur9BfM7n1NFUmVtx2IySsIL9OIp4jhzdYNnWAB7In
	LtopKEUDmB6hRZYCIBRU/x/Gy/eM8XpBWLun39jaXTT6tzc9q4qg8u8WAlqIQIdMxgDskdshhYj
	ixL4V9FO3uLhW9Keo0o/pHRu2DYemLP0Gkz5RLaxugfG384z/2n6sU/unPKwmgCshXurr0/HDI9
	+HndxAxIuTSIZmXfYdHvnGxX2xJDczcT/HI3C9R3tKfOSFPUpx3rCmn/rAkl14rEGr/xp2gqBeV
	/6dr6qHKp/dhwhf2NOJ1kIZu3qLr3I5VsYhajlPr90btVlBwONGJIoWkz0ubL3KS5Cg1someFAO
	IwuprKeRVqrGvplkFYwqc8jypQ60zHXqT9DaY/bgrE6Ax+ZOQImy6TN8ymh4oIf37yjQMV76zqF
	ueHGUi9pUaxOaWCqUzL9brWw42VIKdPfYlPML
X-Received: by 2002:a05:701b:4509:20b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c9b7414440mr5120786c88.11.1798045311208;
        Wed, 23 Dec 2026 09:01:51 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43742796c88.5.2026.12.23.09.01.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 01:01:45 +0800
Message-ID: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
sequence number is received.  This bypasses the per-link connection
count and link reference held by the connection, so the link can be
freed while conn->lnk still points to it and QP completion then
dereferences the freed link.

Use smc_switch_link_and_count() under send_lock, as the connection
switch paths do, so the old link reference is dropped and the new link
reference and count are taken.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 net/smc/smc_cdc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..bb389da 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 		conn->out_of_sync = 1;	/* prevent any further receives */
 		spin_lock_bh(&conn->send_lock);
 		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+		if (conn->lnk != link)
+			smc_switch_link_and_count(conn, link);
 		spin_unlock_bh(&conn->send_lock);
 		sock_hold(&smc->sk); /* sock_put in abort_work */
 		if (!queue_work(smc_close_wq, &conn->abort_work))
-- 
2.50.1 (Apple Git-155)

