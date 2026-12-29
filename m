Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798572264;
	b=bqPQ3WHy8UPWIu0yp3L6Br8OcpZxB0IldUp8EPlf53eqaeRDAH0+LcqBmbbosZIoPc+r
	 uQwYefp5ssM92q7UjI3bfDlSRXWe0xgxfeHt8LY2uaw4inHPNCxs4iYVT6UBnQGcumT3o
	 n2M4tAfezmy1FFSV0/JEE4lPrMl+D0ob2gp8YHWeCr7U4GlLvr/m6iLHpsVVmZfpZMlu0
	 eqdsYQICdwRLYl2nqt78qBX8pae+7z4uA3FY47gJZ6zcNqJKC3MTcLV72nprV2XW2a4c8
	 w4fcoAPq4ynZORSOdfDbIomT5FfyD6B3u+opBgIYjQI/iU97YQiIjyf/sP939NnjX2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
	b=ssekKBKrPMlAfcdA84OvTD4C4IFFlf2fM3oXOhDFoaRyvGmXLSU3dwXVcotNjluLrInv
	 KTjFVfJjsJEP7+l/HSh3P4DusLx6xe0Qlq7rc+T5RHmrGm+Kurb2uPlwEPptJscMWS0OB
	 8HXB6u/2M6F3F/HCp+5YAVbpYGAhwiBLTtgoT+XjVkR37Pm+LYadoE9HKOS/3Je2VV/4g
	 OmeghxaX2SnI58fcZm8gM1ieClhFsx9DBlOFld390gG8k1CCXY3l+YCSkacvYOVV0xXUE
	 PZcp7eBkigURia0krrCQVKZqjyJktoPGkH/oZdxRKeERM7J0oncicfLiATti4nPlUfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A7Vlmnr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4BB606A335
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4BB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A7Vlmnr7
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-483c607ccb4so4191480fac.0
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:24:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798572263; cv=none;
        d=google.com; s=arc-20260327;
        b=KtvSov1NYlg84ZxXyl71j/umB/8yFBgLoRrYpovFKcut+BUr0fubADvkLY7Lk5QXNy
         ny0vc32YrmVGP1CIn04vuqEQ++tIA9LK+f3c0MfeAlb4UmYte18F3fRIdJJsFoNc5sN7
         qhjKAVpVURejzyW+Cw5fCik0SOYqKn0CZJMqBQs+ddD4hzhVaUACGIQ8ENzEyzVnyh8a
         8oGU5VIY76xgAITGVtaA2sdh6HABNqOf+Bq218cUG6/Ss/ujWe6GKXEQ6M1e9ns9qad9
         K/eNB/s/Gju/pRcLzbS7w+kAF2AZnMLznHcltcHo0ALFuDSQeg9zhLaEYg30FjX9vLUw
         MB8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        fh=h6zwFi0dcvXNCTMD0qQsFA934qy+6RdPiMB1tCloezo=;
        b=i+iz3pYTLkZaIzbAPioP8xWl+Hixi6A8TpuV1GbLSvNUFePpRig2i/9eEYfwx+g7UL
         5kSD73TaSLwb4cq8HtPIz2qfox2a1S6AtxPMnXlWxtbxJxtBHAJ1tNAQD1GlFinLM7gl
         98QrqeE77nhgMUv2foa34Efv7kj1S/7Galtl75SMFLILOyoqXY9qYW04UM/skF6lZm2i
         oZagFqlS/r87sasOoV4RwkcNXhucBnJ0IhGBhpX1PLxuuKw2EIEwN1rkM+s7JbsDEOZr
         Nx+Gk2iGPm13Qp3jZ0YdOlxoEq5n+50A1vPzYBMyxeZz5W+dPB3FycUT60ee4VgtgSsG
         0dPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798572263; x=1799177063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        b=A7Vlmnr7+QjW31hWn2bi9mdQECRmijtQXk/x5H3iWmldfGMaWZw5UEjxYdQzPuChd2
         OJ6cJt2z7A3OojhwOD5gw0r1rX4OVXdBvXR/bYZqgyp28bDBOVcBPEPQ29oSMZehgm9+
         UdUNZzvzFjjoO2zC9A4aQcMi1wmMb2jqwjkcMGPiXBoZEL7ySnXVeGhb5e0GZZWa/MCI
         c4Fz23m2Ax+4+MidaXtJLP6pBhpV011qSoiupZsSKw/+r7pfmN98at6sSiga/R1ouaWi
         D0wc8hDBs+juZU40GURey71T+YKrxf2gwNBewllQ+WCmFL1zcDgoCp107d630eODT5/v
         o1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572263; x=1799177063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j+3JyTL2MjctBCnt0d1CVP2dwnmzn20OZSk2liq/wh4=;
        b=L8hjx2LXZ1V87npA4UTbYd4J/C8tY/RRwE0mO2W/2E1iu/4yhZbNKFmVDOXZkvrdrn
         YII6hixV83jsTxNP4nk8tsQ5JmkrOEdrwmYKxMy+2yxwC92cPpS0t0VPtuZZfEOAJvf9
         qcVtHHPxzvDQvE0WkrqpF68wJjRqjovmOoCdNwYV7O5oEmcWoY1DqvoKZPaqsiI2pBf+
         N+KO19KDKotWaO2YA2ecPUx2y8rvYpmp+DCG3JqmbFSnDaIBR8Ouiv3+lthPYvNMA7r2
         w4j6nEMbwcXbGcN/RpOLFHPZtbqciHyfPufKfdwXCJbDeM+L9JGqkxwuX7KbP0fxQtSS
         +jrQ==
X-Forwarded-Encrypted: i=1; AL+hErEHYsZ5ihRR3u+Bv6vzeGBv80dyieWg7Eymk/IY48JfQ7NOsaySzSviCxVVf72yyM2sOLM2aa7BwVNb@vger.kernel.org
X-Gm-Message-State: AB4q+uHnuJ0zfdzA8buvyyj6Ugg4R0dT4IWGuPccOWzvEysj6AsKoei7
	GFmp7Y2xJZ3i7T3gjFh5kWiLZ/3U09eFpSvEj32tOoR6Z2FHk70tXOLvemQNw1MfAmFXcO5nyrM
	6PfsBbupCFOPtcUD34X+vUeP3310bbmksHNxPxRJTdFJ1AgSGPRIgENhf
X-Gm-Gg: AZFdTZdwX/MZda8hygduDHJADBG3Quet6M5uln8fzytbezzX3nw6vEJa+GA/vAdzoUW
	NDW3Nk57p9kkhHOaiacMRMyV4oRSmwDjED27oxTrZbDDxQoDny2IobCFut7hjo2F+Ah1fNFjSmP
	l7bjT9DjtITfOxomE/5uhq0lg/632X9o/lm1DHLEaZyp6kkTNTJCrxRdgPOaxNGLizHk+DmipUo
	n64PcxeJsCeAPeuoLMP8aPJ3MjhVcekw1iffCpupy7ecHQE+dYwouPf6Z5Yk+yff4HKfO0kzkHd
	yDhBwJ7xK2uOK2GhlW9JZofO0ZDk12ZaW5sZC61ElrVf2kCWA4H5UzMxXq2x52g4OAM0bXCp37p
	0PQ/u7enk24eWZmYeS01y1kRmYYq8m+H9MGiYHLCHNIbcFWn0cO0f8yIUEjkbkroNJmxvJtLam/
	F1zPC3vs/t8gbqiGVzZEcGM9Bgzs5ktHbbD3EigQa/scODvhkFf3KGkXRFhMT/
X-Received: by 2002:a05:6870:678d:b0:514:ed1c:2880 with SMTP id
 586e51a60fabf-51a7703487amr22099127fac.37.1798572262198; Tue, 29 Dec 2026
 11:24:22 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
 <20261217225428.2470806-3-rathodpriyank@google.com> <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
 <20261229192116.148884-rathodpriyank@google.com>
In-Reply-To: <20261229192116.148884-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 14:24:09 -0500
X-Gm-Features: Aa3M54r1A0BstxizNmVpU9R2KtBRQx5pOwhoYzmyqq-B2UqbjtsPfKysUuJ7Oxc
Message-ID: <CAHYDg1R5sNsR9C0q8wF5s-xaLmfWZcnoT=PS1_hk-XFxFkeCFA@mail.gmail.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sounds good, thanks!

- Jake
