Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777573;
	b=nj2kg9y4C6WdqrmZaXsg9FtMSqjhBhKDIFlngoieh+qzLJq9UcOVoSIqwiGD7QhpT/se
	 U+756AxzW4NL8oPKwZj/3GI8gJf401yhHZ+0rC8OcTB9k8mI6u53pu9O0HmJ38G4zzyEc
	 bsLcj/CUJw42mYhvgmpQ1TgU22CmFvxG24DKysJ7vfa5i/qT44TihbNgBgXeEuFKt8enz
	 /D5weN1dRu8p/8Dl9MK8xmsnZ0PV5uvNu1PnNmPknlC3wGKlj+8Te4qSLpVngMWvmAO9G
	 cLyjlNabNy3oMfe85MLtNY0v5KnzqpEy/Jil+MzVQL4Vfu86ETuaGD6ITFhrxW6MMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
	b=M2ysfpzYc+5Fa2GzwWwJkPQpoC8v0cFq80wD/Vuj0KY+ftVHXpzaqEH+6Wt/1LVUIbbT
	 WtAF87dQBmbgMxND4PlYZrrNy/PBReSt7f2toEQSdyehLV9zc7NcRD/+rlrthJOBs6c9I
	 W/J5W8buLYUnnB7G3lE7eu6M3+0dt3XKAiJLBOwccyyd7Pr6qfcW5b4Gin8GPD97/fnuN
	 zXSXq2iRV49VQkGNligis1cxDgsNHq2kcRSi/cBEhO8bu6ufTtgrk0aj+gFtaDi5aYrb2
	 ZjDtH7EKQyReekrple4oKJGnApbRexDhtXyjYF38IH+jHLKv2yPIJVr3kKTYYK6nIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276BA606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 00:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=lL8Ph5Iv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so351100f8f.2
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 16:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777572; x=1797382372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=lL8Ph5IviSywttpod4wvAlE65qsbQnhSky6LEiKDO3J/Gksc8Otzf8nfSxSM34ZNVh
         MyHaKfZMLrE/imhiYZTG27vw7x4FbmoEOFYqiYL2ar5cEESKrI3VM9Y4aRnlrc9zu//s
         hDNNBLvvpAmS2+Tx6B1CBhFWodCEBfwkF1bZ+XU10Bkgm41W/u7dQT2tNFdtVpxIHKfm
         h70KXz6TUhiqzzqcEk41OqAClqkpG6st0ZmJkC1AO/akgKQk3sueREIuWsXoFoy8Ks/d
         zgQdCuEslfJdFVxYSW2eXbITbf07uHlRwuksxu9RuYjdK/HD65r/zKiaW98KUboeDLSb
         GMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777572; x=1797382372;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcP05lmi+k28SagDCO7W/KdMgUP1tp1tv2+3zLlY9e0=;
        b=Pboxqekpag4hDmfEnFT1sIHb/Pjogpu5GA3GF0jGBGwfnk2fAW9pi70Mw66amJO+F4
         o/wJ28Yw/0YmjefdH4r2yFfVK5uoLIYk3vfy+FHEhPha9QA6AkwT1GjP/eyoLQ6n/Ktr
         Tukz8uaWDKHtdNtAyv7LaXcU6Ltzs6iBQakD/gudRTvNu5uLwFfLMy4I7jpt3Y0LFeMW
         wU89NXaLqR5qTdoo+l2r3aSEG9Q1S6WdZNDBjPdEQePuXgvpzQEbXzpFk3VtSDPNFrv1
         6CvoG7jvORkFfmMpIrqPL0PBr0swifpEdQHc+bLF3UN3m61fQTiTuDGl0Az0ReFb7qxh
         q5Yg==
X-Forwarded-Encrypted: i=1; AL+hErE1h5jwAP1PEST3YYLZMBjr6CAUAP3q1c+1HgaDS8+MvFSHQHnoOZCMzF+jMEHNwyF17IgNa4jnYGE0@vger.kernel.org
X-Gm-Message-State: AB4q+uFu44QOVwGnOzohJeIBg1nq8JGK92CNrAg2OmHHlum1Z5egiopg
	QfDvIiDz3kYHKKyOvveTMvdTVTAYH/rWXXbZtdUIaKvcfbXLhUOYbjUBCaS2Q1gh4gE=
X-Gm-Gg: AZFdTZeUIet0qW8HMOrOANxkJDpm7FGN8tseedaGImzEqRKysXy+W3JhdsPmI1Z7ZQY
	yVaPTg1hh7llJmf15cEtEqkVOYjdwGqSuySPjV/DuKtNOT+SbdyYrNPW2GClUNvANDAFh/OXrMz
	XN0BrZOMN3gslOu32H4BKLcTG2AnMleqxkKFjT3gekzuQuKcs1B0dkwf7jIqO3ZjYhAGnRBEj4i
	Wb/PpdCbu+PwN+7QyhROV2mgDfsv4xGrhc36xZrhWm6boMOO2QGKsiVi+I27OJzE88iF54rCxnl
	qzMpdFrpWmbkr7dDKrxu/TZhCjQwaihy6zUeajS6VbJ7V6IOdtjYm+6uS+kjzEmgzYy2DKXGxJ3
	/BROcfQW/+zlmpcr2qABajso7SPuxKOSsjzF2rsYjFHOg8wBgpQRGuoT5ZVjMj79vDSbbOlH1/O
	djoayCcSRIRdu2rSzzgvkUSyudvp1hC2JDU08BxoMbvaiNoIkFzhbJNar62+/FyxJ9hbNS24u1a
	Kwdm4EZrdUTDhfUDUMPXYzgBCyAfSRc8gajBg91tJuS3ewpw5v/8OZigmQpGQugXmCpDbZ4asee
	HL5clvJNzck0tnWReIbgSDv5cj9cbBicPIBeKUXoNt3WpL3JUb5gdEcl9ll9I23MLpPtKBuYRhP
	8YdhaZU1aIodR7ERw24Fv3xLWh+FZXuZ5tIFt60W9kM3r/mu8uu7mLgkIi8zJxSJUONSWifV5yi
	uM+HT92vqTCuyv2DneEYxhyK/n9g==
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr1087213f8f.27.1796777571757;
        Tue, 08 Dec 2026 16:52:51 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:50 -0800 (PST)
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
Subject: [PATCH 3/3] scsi: target: iscsi: free the previous part of a SendTargets response
Date: Wed,  9 Dec 2026 00:52:36 +0000
Message-ID: <20261209005237.41766-4-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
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
sent, so free the old buffer before storing the new one.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fb444b5a8..3ef8c9bab 100644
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

