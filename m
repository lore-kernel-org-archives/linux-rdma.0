Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542937;
	b=BiYDF9fB7zkhr9a7dvgXTJUBr2DArc93DaRBw8+RyGDgaWy97laCTvPGL9z6Ur3O0o7M
	 tJVRzQpcXCsp/YedEBObRIgqjQoU0Mx+cKwr5HfgArWF/GPoN2FKO3pDFSCRmyTF9zGVx
	 cQinrOcANfOw5hLkgNlDp2y7ROqW26D44WMOgweeeopLLsgdru1/8j2ycbvYy9L1ntMke
	 fcZEZjL6gOv/pW7x1DD5yUB/qXCP9Fig509n4CTDyylY2HrbCvLfcDqMTKKblFraUeeYU
	 Nwofsi8ns8ZKKZyYnfAvfFVKGKhLaOZSZu1Eicmg2Yj0bzf9rIFoFqdeYWe0GuKPGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
	b=WYScgTNP+PJsf7ICu499ZnNDJrQz6WMQvZyT0crZsFPRPH7eT3BuLak1N9F6D3G390va
	 57xPHgj5zgZTs87MGcVOkYm3OCPnPYS9QXbrfAve1eVC4Qwc6t/OnEwPFBZuhgqOiX5AG
	 KLLlRRjuTmhFFRDzmMDT16y7oLyMGktTlcjn8u8l73tV1ln1kXVlpWB37jLKxqHFRbbc2
	 pmmSURqbYw/jfOE0Cj1usYZsjqsUH02B17Wj3lCT7NnptgB8ZbHtAB2H7aYDxD3IzAUvD
	 P7lSijtOa0N3+UBnsGgyvgcL/9z4zMSUZBg4IaXqpS92YE2wfLZSLO5ehf72NTdfYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztNwz1kh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09F606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 07:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB09F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztNwz1kh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so15938065ad.0
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 23:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542936; x=1797147736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=ztNwz1khO9b5wgDa6EBJNo1aklaBDl/wA95ittwcrPM71pxf/Vp1SYue9YiuLpre9u
         N/A/6yfYrmFfQ4R/JCNyM3lWLgBVxib+H0a8d071a7nCw7XIHuHSL6lgMULPwhKhDo+U
         gqK7YPXf4ak7qhx7Tu9pSuXPSmfNltXvnEwSG0Q/dpHoCZA4qi0H3Si9v74RkO27UK5Q
         WmodzM3jf4iBzGihGrIElxiq3hdvLMguMor9AVSb/jR6ozaM/HCTjGAW/O8/ctZU88oC
         /itW3/+P0InQDpggNQQYvTrYSMwctVn4oA/PHwrHNrpz8vpW+ZYcC8OdlEPy0mhOpHv0
         yD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542936; x=1797147736;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=DcgXwg2xsBf2Zm7wmbkH6jNvGjqZCB7CqiFmn/4cfVMPE1EN10wi7FBKHn4al9ej4O
         /t/n8eMPaoP95fHrD8qwytTtkAIJuCxVP/S47XRToOfkFNWNqdyc8RRzk3KqsDpJYdjp
         S1se+gbCEOAoLqGVil6czdPXjLJpUylF/8liO3CVXOoM4XZoiDBgJrPFNVz9p4Q2gw6E
         1IR7RJ63iDVnB0DMPhjmFQw/q2A09FBcUMojuSr3VmuLbP+rzUEn2wSlvym5YXUZ5AWM
         lmLnoU27K0xlH0P72zSIh0ARorhZfdtJJ4nZjohON23YP2ThI1GCMP9OGthInI/nrwFv
         DTUw==
X-Forwarded-Encrypted: i=1; AL+hErHa1fStEMEMdZ91v8ta142GPHMIqijjrJpZoo3iyJQ2yXntg5OGwyiAUvS9wITImIMOKwXu5gzLWsLj@vger.kernel.org
X-Gm-Message-State: AB4q+uErBzS+iaLRaN0dSouVzel7IUj2eXIyXEQfZg8z2FCcI7TewaLz
	LXlWpzhKrPaeW/H8jQOo92sCLICT8N9NrM593VZQZ4YDWOAYiU1lz9nR
X-Gm-Gg: AZFdTZf75S1GdgeWTmDIry4uaR3MXQanIJg8+RG/fEbtm5xPT9dD0ZNnsbZpIt5lvjj
	sEu8J19lSB0agySM4EhrG2EW51O2MdVEap0tZhhZilK1F3dlUO+X6A9KIVDMYekjOO4yaRueiDf
	vpT3XaqJRIJ/Q+/w/5kJPj75kFrN82aa0VVgF+KbROxS5a6s6eqofSE6u9YsWFWaz/DMElRUyiP
	q0qgrKn1Exa6yj+5M95I6VEgc9eDhsziixtR0UInvGLDO//nqnA9eF/1aPUt2TOGz4sTs2mgxGj
	AD3Df/81K71h7RDmkDpWX/iR3dTMYstRm+J6W5MiTY1Qtfo8K+ShVqwhSV1TQBcoGf3YIv2cN+I
	d9StL+rdagULdezhGdqYsPFeE9wj7uElNh/dDoHvFITYWtV4cFy0jDy4Pg7IC3ICWMrxFVFr+jq
	qSpmzqf1IvTPDXu1OvatMXUx5rSCmVI2tpRXcE7qsxfMKr2F8xm9r9Z08XIVEPUzSnmXGz+GJ+k
	6psiZLLSinYAS8xufPzRBj0zHyN/nROt19lQyP5wUWUnQeDSr9iRN2545xdGiUg82P2yvIIopUU
	Gaqs4TseOh/TNZ3wD8jVqJgkM0wQXQchDyn3P1h+Ohiu68u1XFphd9QAqFJchM/B/U+mj9bG8Bq
	7p0xjfNbjsp6e5UtIruJQAR+JGdRz+UgPMDNUaBTs5XgCU8rvybnP1jj9fVEXAwkvjw6cka+/gj
	dhiwKOxnH9iMdk3JQfPTmeIOp6Jd6tyzbv8P3VUnzA5MMmWIMnmBrqXodxv9geGz9zQMlGuMpSa
	e4HWxQ6MjBVSbkoCqVRcVMa+FIgV67Gw+5EeQpJ2U2I0F5A5GSYT9KORyGDovUi7nSDwN/JSkOi
X-Received: by 2002:a17:903:3887:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f1ba19672emr60076205ad.61.1796542935829;
        Sat, 05 Dec 2026 23:42:15 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fd581sm33286275ad.22.2026.12.05.23.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:42:14 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/iwpm: keep the port-mapper request data inside the request
Date: Sun,  6 Dec 2026 18:11:55 +1030
Message-Id: <20261206074155.740-1-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <sashiko-outbox-252235@kernel.org>
References: <20261206065723.147-1-danjwade95@gmail.com> <20261206065723.147-4-danjwade95@gmail.com> <sashiko-outbox-252235@kernel.org>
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

On Sun, Dec 06, 2026 at 07:10:45AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] RDMA/iwpm: data race on nlmsg_request->data.sa during
>   post-wait copy-out
> - [Medium] RDMA/iwpm: nlmsg_request published before nlmsg_request->data
>   is initialized
> - [Low] RDMA/iwpm: whole-struct copy reads uninitialized stack fields
>   from pm_msg

The clanker strikes again. All three look valid, will fix in v3 once
others have had a chance to review.
