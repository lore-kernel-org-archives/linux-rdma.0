Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679802;
	b=geRtN4Vdg3rh9KlWe7T+njTkk2hB3tRsxi1zXaKaOlYO2k/bVmYbYAMZUf22UHpNHU8t
	 /plg3hg1gbomgdfH2QgQGdn8WyRd9Qd317P9bQuU22NzzpLEdYDEuDMZS+JiRhjQE9uhm
	 +Tv2dfoM5EWJkkklwEtEaYogrwZV5OFc74gNhmo4mHg3CE4QAUn1UVuvZq94T6+stUVUO
	 OAZvT0KugFcj3+snsgnxdPmRgywSa4a256sFV8BQFLkH26xirBhEZiFl+TPDjHLnWip7N
	 i2Ao+yGhK8Gyj87qrncjC3i/nf1VaHafM9NFjdvdq8KoxSfa4F6mnUOKSP1wUdbN0nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
	b=1L9j7yhyTY+7v/5vupRx7U35FuUNixzwqAENdJsw8uZrfkgiHReIO8zC8vnBaxVU4wad
	 QrosAjKhwQmqblrXRy7GdEPSsyBrOCHB9Cyu4f4Lm/jvyp2GEvWWbde2eOzFnWaj82X/U
	 iwbuJUcl98QyE/Ue6Rdy4Aze3AYEUrpGzxWcyvxrU/ODi/SuM7AQgZ8/Vg5C891TVF8IX
	 0PZzfNFUkceOFY5XJvPh+MWuQ9ujMMazO2duMluHG/nvVIjRM+HOv4pQTTrKihC6fZZPj
	 K1oGqne2yBxTYq7QZXjG5EZ0Ua0Os4juvWZ/f18d6sdJvYQVfCXzBMnKGZR67qkOtmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UARyRJvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB2D606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 21:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UARyRJvK
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-843b6f8e2c7so5533701a34.1
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 13:43:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679801; cv=none;
        d=google.com; s=arc-20260327;
        b=oPnDpyI+8JNwPPAY2McrE9rsPtgliNrOgeFOLLXiXuSfe+hA3WF7FRDTubQ3BvwXCE
         FJfXhwpqmAfUwTgz+NOI5ammtkdUQtHjVXi3ZesFi0AQoUimW5EWfSLTTIyUXk0EviAv
         JXSLk5MOSFWuCc+BDjoDQYj2LzMjj2J64a4Sb5fLn3XDjZon2hsA+dL1GCEa6pdaXT6z
         mb629NrZDSkg2pHB82/Y663vjIfcgD4WHe94nFXiWsdU6xmrnUXCkPbVrw+ZVNOGTbA3
         Qpa9tsiwZTzLVeY9s7Ldc3FjYd06ohv7CcvM3B4pLITadwF01U+XYQPgQMe280/a5CKO
         NXUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        fh=4eBq4ceAPUEBNTwXrkQW+DHd6J6SVsuZUcaaVvi3xCA=;
        b=WRu+iBtyxQf4MD0dMKL9i8omNsCH09ND7eUGs0gzNma0fCWCGdNpcLBEoybCEPKFc7
         cs6caIsr/KtQt5J62JSOSULa3UWQWK5En7oq4haPNql7X0h42AiEWGF1agOwcD1Ki+EP
         VCD13ltOhWSGXoupGN639SuHbeJRFNsJXkij3NSV1Zf4/D5B7uz4EOyb8g54VPqyQJJb
         CxqyW0DyKPuSqzwx5NL1kRzkzovWMMXDGc/f/tdTz/vsvvAQUcFu7hfM68fuv+U/c5ws
         pDjSt7GCiIfZTHFQhd3pPYRBu/j5VIZTheOPlVXaxbyw9eHsxF1QMXBM45pFOM8N1b3m
         KsLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796679801; x=1797284601; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        b=UARyRJvKKBn/0+YKNm4GgPAhBM8ZaKZclvXKWRUl4Y5zMmevJEDaoTfl9dp6+So80x
         ysjQZWVzLM0MaaZ2QsrfGv1YS2NYczfsWJZ3r6otLBXT3iLNZhG9/0c8YvOzEBeAVuUt
         ESE+4aqm3zmClxJ3Revq+0dimbzmZ9ARZlY9kUlVOnoBNTc++yVFAHmU7NXZlGoEwuPk
         wY7920LUrF14NCizdXgig0SBn8J7DINl1Xe1zLJXc5vISufyN5x2b+hSUu9ErRHMoha9
         xBc+liovLjb/fISjbVV0F/FeNh33ImwFU8tQ6AYjiKTa5TF1AeaamyCNJhgijSUJAeps
         J7Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679801; x=1797284601;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        b=xO1FwjyiwVXkTL7oBaXswDvZqHJAr9KGL0cRAoZrsInfBbjjXBs39iiUB9wLGMxJ5i
         J6/y0kFg0IaM8PctYuuhLRet1IaZNJ6xznvzYUKGpoQFbo2+8B7CPgcI42DzMe3CqDDv
         9K3AESAKz5T4YDSC0mWCBsT6QgBIsWY28rlgh7aR1ImnKDy97/66nRbdS5XajMJeFAGr
         VzKvEnkr8plhk6vNR4ikTD4PbsUmhvj1+ojC5IdakCT/uStBHCEGhR9F5/Z+BAnblVmX
         /P0b5dM31VdRQiC/wLlXiACsNR65cXYgrJKX0CCc5+PiPOZ8CvLnbZnzUr5zRdAzc+Ov
         ldQw==
X-Forwarded-Encrypted: i=1; AL+hErES1lW/TrxNNDOUm8hGy0Mw+uVa2yeIjisaQ6MrNnGdZ/pE3KoUL4Der4UABwL8adGa9Ts7thSyXtL1@vger.kernel.org
X-Gm-Message-State: APuU4Z8ufjHaXnXhaDx79z62MpFuREMbryG0tLTTtlk5UoVBxbssz0R6
	h2VzcXjLViXL1X6x8hrzlX1BGQzqiWrqu0KW7n4ZDVMMtOX2Zlt8Z2HB0dNtjwPRaalwJRtM881
	Yc6nv4ERU6ZAzJnLfPsN4WpDEAK1iaYGktdy+FzHcG95zd1wo4mPsbd7hd0A=
X-Gm-Gg: AZFdTZdtpkvLpzc2eNlZcfjQisEbLL87rqCFHDQLVFk+P2/ou78TFnN1M0+1zaT3vf5
	k3cWQvS2onBlMNUypFf6saBq3P5jeFS7afHaecdnHZa8eYOjcLgutE619JuJs6borib7maxIW/t
	pMQmCowSQPh/Lb4NH5TTt1a9EhRzsX1poNiYXishSK5GXkVde9vUzi2Scp2IrGUc/6umbcu9zWQ
	kYTNm2+buTvJfGsRSzeKaiehqaxof+9kYljkaYKKYR6Qk5Qdn5cGbFUXHjDJ2/+MYFzGsbFAsRf
	qgGrl85LPFEHNjwGO+u1yGoBdbx2V1T2lmEZpqy2WXymWJh87qBJt9H2mVEHIWcLs4wRRJ66c0t
	jO+qoAG15WBavhe68z43DsEoXPpbIUwhHo9+ItXhPnwgBDk6X/EH5b/dWZAJsCmE4WVVzMLY0C8
	W5Shr3DQ==
X-Received: by 2002:a05:6820:1504:b0:71b:77ba:bdfa with SMTP id
 006d021491bc7-71bf20aa492mr9002344eaf.76.1796679800770; Mon, 07 Dec 2026
 13:43:20 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205145247.1712139-1-0xbeac@gmail.com>
In-Reply-To: <20261205145247.1712139-1-0xbeac@gmail.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 16:43:08 -0500
X-Gm-Features: Aa3M54qdMLxrW5CvQ3-NxQ-G0xB5umowRLYsUV3QatEWSDyPpQwo_44U-DX-ceE
Message-ID: <CAHYDg1T3YvhziRsx+O4R3ssrocU6XamhZoYgJ7TP+m2P3HYvTw@mail.gmail.com>
Subject: Re: [PATCH] RDMA/irdma: clear push_wqe_mmap_entry on error in irdma_setup_push_mmap_entries()
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, linux-rdma@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The fix itself looks correct to me, but all of this push page code
is unreachable today from what I can tell (which is a separate issue...).

iwdev->push_mode is never set to true anywhere, so push_idx is
never allocated and irdma_setup_push_mmap_entries() is never called.

Given that, I don't think this needs Cc: stable. It should probably go to
rdma-next, provided push mode gets plumbed in rather than just removed.

Thanks,
Jake
