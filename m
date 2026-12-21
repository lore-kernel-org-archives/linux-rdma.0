Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890635;
	b=R+lFX0ocUOj/TnLiSViv1tSiGMXNBalIHiJzE0t7JcVDHY1+B8pfq1iaKgRatapoEU6c
	 WoS61S/j6CJyzM4FSQzhfon7GEcVmvGVkYLUERreNbjMhgWvUnmHPC7sfr3ED8+zVLYy0
	 OwHtWoU8E7XKikgQbTfnJ8UW2qE/y64O+z0SwSmDT6Izkqd/phzhvaKi6pqb6qfov+Emq
	 F03xq2IIuhCZrje5BhXiRwqZzF8yAfzeTnOzoTO/0uydxDW0Nz1mARYGWp8zyxiH1/TLK
	 53Ug/AJkBfMB2QcMsjhcVDIvWZVW4HrDH0lnPt7YAxyAo+/+jNq5wQKh5bmFu2ofj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
	b=wKlasKf099QBjqIb/034kLHLZ/lYGHHdhmTbrf9usWV52FLb4T2DriU+AuM9OTVGWjAH
	 VsrF5uXxcXHgwmOGjd+NwMDW16T6xNUXmdY5fC5vMWtzdCNGlPaMZ/2SbMgfo86IvmDud
	 lM8OX7Q56+H7FLlbd4bj85plyZ/DQvn2G4rSR4FaZuvZ3nIzwdw2XLhvyxqwVcFYb6TjR
	 BG9BVdMdFQO+t1nECAwznpoIpwo6Iyc0pfSNit7cenbwZhDNOnjxUG2YjOHExIhg/Cu7V
	 qf54tidWtuNv2MplRaTl3JMFEKB6mgz5N8qM4dpYAP+uzQrOeV9HAGcu/V+Jxz+fTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apDF3Xdy;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17284606A330
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17284606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apDF3Xdy
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53dbe9b8d6eso78002b6e.1
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890634; x=1798495434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
        b=apDF3XdyfaHceJE42wt593MlEyGiy9Eac1t/oDdhGZFNcQ6z7CSpGk3KjFPX1L34BM
         AjjhKIw9dzHb3DK0vaS4bYBG56t9mOPzIfYd4bRpoQXw5lPbXLJELJqzvzPnSoyS6kN8
         iydxAyLseYKsDbBcPeNjdCAVKJiI94r438y5LAoV/G2LmEk3QI+QA1TBfNZX1lodlBNz
         gq068Rpq2m5ikIrTwFpXeST2uT/rdY7hZqV/sNx8NtY6MzsVwQ5PUPzmOOWjpN6IPVu6
         aCjGwvJwBTEcfi/kTWDv096HBasT9vnEpjX37IGYCea3DRTa1ZN3QGUtrEkqIRSGlMWk
         weXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890634; x=1798495434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+niTRwNIvmppt6vnsc0cEDDOSZ17IFc4I1FpAAzvPic=;
        b=SpA0lT9t/VNqngn8LWf7PMlpsFcPWfSPlVJBEv31ywZFs2EXhyZ9UZxvep81uj3y/M
         CJkv5NuzFpBKvzX7LMADtxkWT14RzT93aPXVnzJUFFr1UpDykWyBSV9udrVi68Ww/UQH
         wPFkMnUhLF4rXc70+zo2IbeHztKvGsK7tqAoeC39IT0qUQawNzHQNccUPTtLB911w3Fa
         hGaj8qhKKmBJl8vCCiMwpH9zBoqD1l1KC/8JgB2xt2pGOO65VGiSMbHEtpX6kWuJH/Yi
         qRgW0EFWh1Hg2elhfV7Ajl26pFkEsk8nH6yRbOIwCcDZ9OOSmomWLXWY6by/wZJtLaPY
         DlyA==
X-Forwarded-Encrypted: i=1; AL+hErHK9Xm2z2UQQf/CrZqYJCrTuIVD8QgpW72miblP8sYJfViF04ZGiByqdhjxceYdiwPiTn4Z0pYxhQ0A@vger.kernel.org
X-Gm-Message-State: AB4q+uEYhfp5JI/tIA21VbzZu4NsYGcXL4ZYzlHtQfsjeLbD2h3fGU+J
	XEjkdG+O8Q69PHfAbr90eQkXg+y79mFszq1168YeUfkXy8R6M3e44/Di
X-Gm-Gg: AZFdTZfCUm6DqpoD66WhsXKYogRDesgSsp6FZjiQ/JT/dMv3J8h0ACxiqOiVkn8mBZ9
	LNA2yGR207tYutvR3iQYgs4EybQ1C+NQEJ9GW6LJnO0Nr6yjixAwQ+q1WFPVdKUwPGk0FOJ+k9C
	eak7OdOtiJhv2b+ZckVqJ0M/CM9/MgzS1Wbc267cTVxICACeyfVidDQ1/iI4dMIvtYMDvUrLdCY
	37R3ZNUyFR9vWtuwa3gbzqtBgzos/w7fa9ZpTyznl2ibKSNO5OdGq8YlIM/13ac0O1jrDcwWRsl
	lSw3iDVdEzCgDb02vJFWrzaf5LJwfJ1zmWYXInNfWv3oXehdt3pzaQlNWMOxVbNVRgXEwok+U1P
	CrPfs6g3r8BUEtPHdLYI+mNXo310/oFj0nzZwsIifpKUd84FlWfAbcz6a+5EHbYOoMJJUt4Llq2
	SnSfdrtSOUPtEqNEPDg4BO4GhN+mNaxOuQwvfTfHgEKeByVps8a47KUvAoT800WfRipE8vOq/jn
	dBFvNquwAJf1kdmzb06rJaw8dXA/u5VMCdy/+C6pVf3tFo32VBXayGp8J8jek1gZdU4AnjAywBj
	joCfRbPZSntRTi9xC4RbvAZcUZop6y15uQ4W7aS5Cr1aVNl+ez8HuFrlu9de/082phjq7UB55sd
	xD+8dLKVH1k3fS8MKYxvl6G7Rk4FxnjSDV+xlgmYxDJXVGo/h5xajym3zOFc=
X-Received: by 2002:a05:6808:2385:b0:588:1ff9:c118 with SMTP id 5614622812f47-5892d191215mr994641b6e.26.1797890633939;
        Mon, 21 Dec 2026 14:03:53 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm8594156fac.3.2026.12.21.14.03.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:03:52 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Mon, 21 Dec 2026 14:03:47 -0800
Message-Id: <20261221220347.48906-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261221074355.GB15982@unreal>
References: <20261220234734.16951-1-evanfengff@gmail.com> <20261221074355.GB15982@unreal>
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

On Mon, 21 Dec 2026 09:43:55 +0200, Leon Romanovsky wrote:
> I don't see these patches in the ML.

Sorry about that. The SMTP connection was closed right after the cover
letter, so the three patches were not delivered. They are sent now, in
this thread.

Thanks,
Yifan
