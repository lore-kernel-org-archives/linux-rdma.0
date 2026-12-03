Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312381;
	b=FI1rmnwDOzHj4qm3BUaWxTy3eO9rFyIj9C9mXm0KUJfE7jW5qroeezfP4eqfuUhRA1Os
	 ZWcQGqeGkM4Sl+9b0ztk217fDiR6Sr5wDXAYLPVtgPNDn8+SogTH/JlZqKoeb0MVyw74I
	 xedLUagxzS9wNLjddxjgYBwfbrL1tEboljMMOxAZyeliCvqnxcfNvWKsg5f4gQ5+aYG4b
	 xqtb9jM368xO68iQERW0BBUYJ0hUosZ/v9mllKjdY4BfPO1e+Qp3yCsvMx9wcF/j3bzUu
	 JQTTWMWoBzZaChZ+x8KphHpjsmn840HBLVb3G1R1+Qn5XDU1KMp9NJgYv4qnEQfV8qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
	b=NcjqKcsB/vpo8z95TLTzurEZI2QjrGHrelbmeHLBzRQ9sC1eFHeBqMWUls47uWoYP9Zx
	 U/PGpxtm5VVihrcE4QjZvv87ggF9c4S/uOrlnbEqMpDgcD7Arvj/E/4VBB5aFJhEFYm/1
	 H3jZFdMb0lnwO4gV9pTMML8FQGAAyTHdQ4/utYUQhNpFPPPbPsuRjA3/My3XAVfsZAaWP
	 B50v4x4IHDxiI4hqpSVC+nPp+zxvhsLVkcjm2LMUdx9WC6zfPYTeg0nN1SKqezwGqCFdV
	 037UqXgCc3HR7kRivyaOxp1AIDLe8xX1ymfGg+bZ+MTK1qrDMWiZXPy7qKf8XzSkOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B61606A32C
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5cd9b3131so225423c88.1
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 07:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312381; x=1796917181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=AAyIST2XrDrB1XbEULalazBmFrTx2h8Mw4/nW1GLBGPcPLx6WPmCnw2HfZxm7uOTMx
         vR609MMvogTk+NqwiSTHtOKftOCStOet/dqVFZIWJ1XMKnMtPzFE2X4BBj3Wa9WYosJB
         RZpOp/9UvSrjDZPSZ5tuWkHTCIwa4tpy0dz6Z//u7Xz55aEBYkNz20RyENgIDqvtLYpE
         IAUtQ5AX8VBWukpwObqZNWXrqEqZIx7oYVPtW82Wwhpl0uhgVkEX9Y8Ov3sRfD4hJy+H
         wPIYlMTnPZ0v6KyfSwdg0MyK1uT6serYN0Pae70TzrB8GHQaoc0xFew0CmHhEqUp7Cu9
         7exw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312381; x=1796917181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=RtjFIFyecw0x+llwyBebR7BtR6q9EY6ut6KHHVjhuYL6g8SvsjDa877uA1Gf7kA4IH
         bCDqkWzzxIVCXRWrOq1rdPaw4hVPIP1aeH1KmpTm1dA4Qj9+6k8z2Yjplkro3mEH1GEQ
         e//fX/MHk8M+/U0gu1mR4dCSdXgLnoMUplGZSfJBX2oCA7p28rmjFCMdwctHAL6+U0zL
         lcxZvnBndfG84uM3hfRhz+TI4juQHcGOO9u1/6VhJ7NSlrotxe3e/ATllryaOpLdPWHn
         A0fB703zzAMj4PE6mQMfbq+Jc+R3Eya8RjFgz45TXZd006KwcB7ImGJMDrZjfyHx168F
         sCYA==
X-Forwarded-Encrypted: i=1; AL+hErH9TBmldE4s+mszkyJRqcevklWm0NyrumjZUBALuJ3QwbgFbvb/h3UgQ7UUmheOGhXNrGkKXTXGlFUi@vger.kernel.org
X-Gm-Message-State: APuU4Z8AhJ3avxmNIDHDor6qma1sJqRuDvcLSH4XrDQE6P/cXubFGznP
	O0tbcFPowvrcABwT0yqlAqrwCuh9YMsKSKTzvRUkWTBZ30bmkgBZfTj1
X-Gm-Gg: AZFdTZfPl5lPVttkVNLEPygc/wDTYH52eIoSkAc7d/I6hdaWChri4ZqA8FazvDtACoY
	B8sodjEH1TMOdtA5Eg79v1tie5DzLwT0p+6ikMCpyX4gD2fvTuBikcxq9lur82imhGLYRe5eKzM
	kUT6QJPiBxI0RVxTUyXzjG00yL3WFU9v8NV7c2KE45Nz7Z0xOooUkcEEce89s3Bh+HMfKlNcy8p
	xQD+WZxpuzy+LtXIMIn099peqG+urD9DfXoQK7yuE5YjH1fjCyG6ITd7qzb26RM4oi1fNof9ZN5
	89DJftyQMURgqABcJ5BCQyulds+7t+2083wvL2hE4ug3Ng4VyN0Bk0NFLJn3k2RSGymIs+HRMy6
	jFtIiS3UILKRoyIph08bmnRhbvGPZ+AIJRxKk8pk7edBzy+2RBJPugdaD0kyQQKVV3FC/Yti0S/
	lcS5zFdx/Q2/Re8W1rqqitac0vyoYki9VANdJL0Yyx9M78vkjl0VWm6XaHX9fmnRHcyZpNydM62
	yx+t3a6bcDledcoH9s04jtWiY16EVC2sJkUeB7SZsVYJ2oDXbJTB7Csrrqkiz4O0Umiyd4iBAxB
	7su6be3IX82377MQQfmZZSt7TMiS3FtaLOYeZoZw1f1AWoFrsPTGhutEdFbJk7WBiNyeqBITu1r
	UJIe00AosktELqHsf5pk1BfHDVFO1AD1BnNHOLr0=
X-Received: by 2002:a05:7022:294:20b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b5ced718a2mr1943770c88.9.1796312380439;
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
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
Subject: [PATCH net-next v2 2/4] net/smc: check the ADD_LINK_CONT send result in the server rkey exchange
Date: Thu,  3 Dec 2026 12:35:12 -0300
Message-ID: <20261203153514.1440337-3-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

smc_llc_cli_rkey_exchange() checks what smc_llc_add_link_cont() returns
and leaves the loop when the send fails:

	rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
				   &buf_lst, &buf_pos);
	if (rc)
		break;

smc_llc_srv_rkey_exchange() discards it and goes on to wait for a reply
to a message that was never transmitted, so the round can only end in
the wait timing out. Make the server side behave like the client side.

This is independent of the bounding in the previous patch and can be
dropped or deferred without affecting it.

This patch was written with the help of an AI coding assistant (Claude).

Fixes: 57b499242cb8 ("net/smc: rkey processing for a new link as SMC
server")

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_llc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index 818dd84e720f..e41011d19b73 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1400,8 +1400,10 @@ static int smc_llc_srv_rkey_exchange(struct smc_link *link,
 		if (timeo > SMC_LLC_WAIT_TIME)
 			timeo = SMC_LLC_WAIT_TIME;
 
-		smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
-				      &buf_lst, &buf_pos);
+		rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
+					   &buf_lst, &buf_pos);
+		if (rc)
+			goto out;
 		qentry = smc_llc_wait(lgr, link, timeo, SMC_LLC_ADD_LINK_CONT);
 		if (!qentry) {
 			rc = -ETIMEDOUT;
-- 
2.43.0

