Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785290;
	b=nzGNYU6kbdt/rw/PLe08UtT3l1n13+WPImUzggoQ4D2ZpP5OpQVAs1zJkz8oxK7C+a1z
	 mBEVUw0tZtVXneI834m4fjgy1Uf9Ei6DeiPvoqFktWQIs7GtcYDN3LctiKLs+q+qcXcbk
	 3mVoWnIdp+3G5KfYl+2itkZrO1ui1tkVZt7HAyqhTeRVwM3SIIVhuG+WnwMPlSrKzqBot
	 y25onoYCwESRJ6H39KohnAdNVvWFNTArmHDi2qZTXBq+6EWqsN7BPhRtPRS5ZYhL718pw
	 8KzTLQ8klvkdTaNybuqGp4Men14Gr0y/hMYJAL+gV9EYWkr5hCzDof+Cqp0iCZEnVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
	b=tyN4Vv0szVsWvUfUdKlEGG2DgDIF+itwJsFNcjqbLE8/vQ7xfUaVsfWUOxMUur11izb4
	 IgGCAtebmuxB6rZWVq+auIFXagB+P+OzWWLnnRfGdVUUMVaXT13rOe1OghsH6y2zlj1g0
	 gYf8KFDsK/UGQvehQJU775mCeWCSfDuXGaN0ejYER8LsaaiJ7SfiNe35HV94nthFgzLw0
	 zxc82Rs9VdFds4WAkKfPKRuBaqvnzi0MtiFAsEHXWk4VYJxl1/Nd87CYCla4ksY6/JC7n
	 FrTTjyDIKWF8LXmUAM/O376u/oM8J3i897MwpY+uAq54Xw3/ld54uA/AWZbIIB02blw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835E8606A336
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Vp0yi3Io
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so296233f8f.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785289; x=1797390089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=Vp0yi3IouM/fkpdc0CFLMk7iQfGiUsEUkHIReOdSbBltdeHzfuO3YyLxZQPJjvcerK
         XyUrRb+Ysc0q9blG/0/nQTfiPO1WvrHHCoF1gbFZMuNr/TGHGdCqZMLXpCe43Ke1ePT8
         LdWJf7SEOnHx5+mmveiMuyOEt9XdX+v78NhbNl2OS9PbmSfKnXONJF811eENoG2sjjVE
         gB6a2CshaNzIDSVWneZuZkRqGPpj70XIj2ywwWB/GZLO6F9veNM83qvxH7uEahtf5zoa
         8DpOsHpqzII/56mB26wGPr9qj97cED+7lj/Qxn1gPqr+YMF+p08AnwsKm+KtAARIMoqi
         sibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785289; x=1797390089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQGSqw0DKHVbv4ZKDih01tQTg1kZ+XUS8k/Gg2IffhQ=;
        b=bIMYSQFHLcqO4U6VF/Drk34k2WV0XoDyC0tLX7VZsLCi2C53xmyOXwhiP2KbMhWfkX
         GZCtIcPUMerr1mbVOt+ocvU0fWb146XAOzC1iLj9Rr7Tnd3SOQs9pEMeSo2ldm1SfmD0
         fs7Uak4KlY9ww1mccGCC7c7Ul6u7gpBqCCgHYk001McVFfvJHwcrlNHOHLpIlgFyECXa
         7Xqx9GCeoc/uku8DmTFUlvhe9fVU2oJ4jrBaXhS/pgyfiid3nobgDWnW/pMCjoG+ZrQX
         0KGgU74H3/XElx3pdncXfgB7Pzb/mU+v4oYM+OwXlu+CBtFEy0z45yjVij6y2lIcdyEK
         tO2w==
X-Forwarded-Encrypted: i=1; AL+hErF85jcq6n1IQtKUl2SisfHjhxfuRkowbVYPwtniTu1Fpv/CWI6G2WHtOrEntLeX10bbMQMd46xJDpVQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHUb3R+T9cKzBSlVl4SNpGmncJuOGcFmNb0DmPz/aPSHjCgiBZ/
	CZRt2XhYCf1UZ591QMntB5YCG6fmzo7hOYtwHv8efsytPEMlXpEbc6mjto+tmNnXm5E=
X-Gm-Gg: AZFdTZf+XDoCdq7RPDBeaAA6zxei2VtLlDKrI0aV6OLIxa6w7PBJnERX8KDNO9qdEMz
	PI3Zjn8WsOZfudjzU9EZtDDDcIPKPT0/GqedrktuFSfqK86Dgk6RFzolh9zvnnKvaJZsGm3noz5
	Yal8c4F8eTtU878f3LHfHcRjKr68+7u4IuSAFwkxiMAp3c2BW+BiY/WWsi8Izwx1FROrKiOMZ8H
	ynTik4XhFwNFRQVWjlT3RbQ8kCDcXdtMFwOQARGh/aWBdWJlFg2JOS9mvUPhXSDEt5vIn0y4R6l
	rBaf73fudZDPMenR7HyrJfqLXIibk7vyypojwkoyUSeiGoAzWjhpy+5zaRDw+aaEXhuCulZVDkM
	BNAhObYN5FKzcSwXS9if3mOK8ErA3YkSp9D7W69i4wPfB6u8Tra8tBouh3iLlmLVszDYMT3GteR
	QGEBINqUc1H9tjWioVoOQJW5ymZAkX/GC9PWdWCoaa9Db6fFnsKaiUkwypnj8QqtYaqFWyXPe5N
	Avs54ogGQMKXOjQVsrhzyNRcgB+B7/Tv7KICLNthm0e0obuFNbKCsXS5mgRCpxSRhKydmzx+VJY
	jwy/cBb/VFzn3N6I/EZ2GtoP9BPR36JpmNyUTgnsruOmSFXjMcM9S6JJIkIwLL77yOEVRLd9yVg
	ypgO6qOrwfPEKzrIhJNNt4HnHWcf2RUSBTyZDE5uLYI/o4FF2NPZHJU8H/UyIPHjcFUuYN7HqrR
	5xhwRBHDXlquhXiNOLEaxtxjUSBw==
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e03aa12641mr2898874f8f.0.1796785289079;
        Tue, 08 Dec 2026 19:01:29 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:28 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 02:55:42 +0000
Message-ID: <20261209025542.89773-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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

iscsit_build_sendtargets_response() allocates a buffer of up to 32 KiB
for every part of a SendTargets response and stores it in cmd->buf_ptr.
The buffer of the previous part is still there and is leaked.

The next part is only built once the previous Text Response has been
sent and, with isert, unmapped (see the first patch of this series), so
free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 06b8e3702..5652f2506 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3462,6 +3462,8 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 	}
 	spin_unlock(&tiqn_lock);
 
+	/* The previous part of the response has been sent. */
+	kfree(cmd->buf_ptr);
 	cmd->buf_ptr = payload;
 
 	return payload_len;
-- 
2.47.3

