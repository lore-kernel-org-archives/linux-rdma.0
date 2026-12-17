Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517551;
	b=MuSphoZbwrb4NV6jFT5V7W9RXRP6RH4vUn+APHMaf7Tijif/fz/3XoJYJ77A3WrnTdae
	 JdysQ1JEGirfz9CjSY5kacW8eztKRPOIcPwrSysYfLlU5KFtZ4HwYuvWhDH8SL4jDAPB/
	 dG7MZuau+nwe3E5zaVbeWFN2slyc83MgZKM+nvnpvwR3d8xcpk7nrptCgPPBa7A041leP
	 UhOqhSa2pzSFuy5P8hRJv1g7n/4RynzXBgXFulEQ4OgIPqEGE1FqPTUMZYvWxYDYXtclK
	 CWK00HTSiK6U+ht0vwC0prK4pGU1RFAmrskjBD+RNHOssAahPZlpUsC8+x373/ADjww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
	b=CZFMJ/90Z6LVG6n38bcMms0eBsVsBPV4568pgmaYUdWPyq65d4ue6Hvu5S93m4VERfE7
	 4eFc7G+gGCAxsqaognvL0uZgAQSkaf+BTi21fwtN+Hu2dzRpfeVzlVqK8pR6ZFYNmkNbc
	 VoWi6RsbunJC7btLPNyKPiI4WCuNM9HuLYGfWlYU/j6deg9tzMDvSfh9x1MIaf2UVEoTj
	 OUnYvV8X9hPY5x1ZXYkmbRsNnMUrAdJvw2XPAh4UOoQSYIjHnqo4radUqVjb5BTaz1jqj
	 z5g8rZTTvI1Ji9QYdKFzvIsAGw8hatGploZVPZ+xyuoh4goMq+5fxg8iinJEL+WQByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DeByiX2l;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677F9606A329
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 14:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677F9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DeByiX2l
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f045b921caso4625715ad.3
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 06:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797517549; x=1798122349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
        b=DeByiX2l+S1YXaVwg/4d8SFBZcfPsVgrlg8WMODsFkJklbYy4uo/6HwN/5VDxAbAtB
         LKV3GIxdoF4r42e33IS/hhXg46Hrz3MOYvq9AqR8u+PR5IWda9tcbJv2KEv601/4n8R1
         Zg0UMyJOaWhXVzcbQnKuENsQvXQRhyGS7NsIoAyiO0LrH7Woi3W7Qv/zfosuuLySzMPW
         MIS9nhCIhWJkOn7HggGIQ7msZPXnSBMk8bHMDUTJL7n7v4qjl+602ZnyJIlDRkMfVsUl
         bTKmxBqeEcHWhlT5t8uiveHtA6XmG6GTEBFNFqrYfIQkC+yltOzFeenY0Ma/MlgyGwHU
         cf2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517549; x=1798122349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=11jSdPJ+hR8H9NAQvQBPRgvanl7cOU7/dBUkDVbsjGM=;
        b=AS57+i3HcqR6CUOTYU+fwIzNAHLK+sE5sozaB46ai+UE8oDiafBvWuXU61ArOBGiwb
         +hXd6ttQQFWNz+5MYKrgSHIMFsUTGqh9ZvBHeLi3C3wRMmUgT0dOQdiqEbA+yKMP3CjT
         e2aJDRsXGLWU3QuTEO4szu08LgsSfY2n5FMHu7pC5eGUTaN++8n2ub0Y2W50012Sooai
         xuR+TL4zaqdoQ/xbxW/hz2OERCchqSQ+YAHAYysjXESaYx560QP7d8lYBIsQt2H3nmuq
         d1aY6CwQG9IGYt0mZeI+v0b76WuNujXM/BBXpG1dWgFWqnVjKk5LyfHpx5uCXm9FbKA0
         YKvQ==
X-Gm-Message-State: AB4q+uEKJXTpzItwP/Gq0IUySwo/kOwyOcHHJLfjcbXJ3D8r0fmxZ/pp
	XX8dwV8qxu0lywG3Y2REYuaYK0CdFGgCEVtWENm5cHAUBR3Nr20QO3DkHpcjnAHzIEM7NeC4zzi
	s4VFckHbUoet6QSMFuSWWcRWeLIDUKwob3PL1
X-Gm-Gg: AZFdTZfjkhEUmVoqK4kmoWfk12toVW03JRu0mFzr24wMK5Jz3RLYD57Y2cOGIKyn31E
	4qs2l7qMM6tw4g2fo+X+3OjUGqVZwFk4oiPkgAFHuLr/m84SqfV5M6Q0OAbGkutfrfMLGkJ+L30
	aTfwLA3tTRCdvoAr7RLvQ3R2x0AWmnM/BTlliSq+SYaehVpws6Y0UKNkZNhuayDC26Kk75ORhUk
	tF9DgYlmcncRY1W3uDW8Amp3xasbNSFAyLwgXA+UHqwGbLvwz8S6qx3LVohMqbmGllOuBaZKR2k
	Mxg4a+YBOO22V+OrwnKQPiKzbqVGnxcRc+JdFTWfpPkJ4jqZQIilK2dDLkhKbe4MCLtY9py1p6e
	stmRf82K5pDl9FnDdeT+dS5eS4bAanSA4IUVk9FoyEN+DqTc2dw==
X-Received: by 2002:a17:903:384c:b0:2f4:fedf:62bc with SMTP id d9443c01a7336-2f54927302emr19509335ad.50.1797517549449;
        Thu, 17 Dec 2026 06:25:49 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509cc712dsm3852025ad.48.2026.12.17.06.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:25:49 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D0EB634068B;
	Thu, 17 Dec 2026 06:25:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	tmenninger@everpuredata.com
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Thu, 17 Dec 2026 14:25:48 +0000
Message-ID: <20261217142548.771249-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217141839.GY32164@unreal>
References: <20261217141839.GY32164@unreal>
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

> Given the number of AI findings, I'm not comfortable accepting this patch
> so close to the merge window.

Understood, thanks. I'll resenda fter the merge window.
