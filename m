Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680611;
	b=msiqKtmsHHU0FWWnGON8e3I8mMiE3kL2d0sL2+pF2l7vni5Z2yk14lRwdyXkDJOXcgh4
	 5glwAsqr3RNapA5IHl6bDBCWuLQmyqCDsBOezjfLPetxQqPSEYOxJIXtbwVTwYvutyjVH
	 zCe++IQ/NVKpZdBn0I/rJsMokmeMgYGxlSTRmV3yq0ao9+NINxlQC2b+wBetxoEvmlZbi
	 szsS4xNl7IIKFvROkZulwkL9qutIo4UhjwBv1Bo/wHTUh7E1gv2CND1bScj9xH+zQ99wG
	 4wCw42nH2f84eAu6O+9AZgap+Vyyce90kuff3skCZgX8qjWrljwmm1rRcbRc383spFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=pT63gwttklHn5QN/63RsdXym8qCu7bmJfc3hNJyt5ZO8HDaU5777E0ypx25FMS6D5qPb
	 CFBmfVRl1rNoh/9rD9/9yPs91GpLxkSiTmcWXlzhF6+TE8HgWJtiFpyZsMKQqFcoQ2DXQ
	 LTRttSbnKHByqc9R2TU4n6ML6ZlCDR1li9t4LPdyAZnkc8TxJd5ACxHnELXLek49jYhd8
	 RJDR4sGX+PyS5o8cWHHDE7VxSUFk6TMRko5oXQHowYlCRG9yqeVlMXYERP/8LeqrdImW0
	 bHWCwubxJddNblBWY+bIexV/zKUBNTyWPX6dWuv1hXRAK8J2yzU+OYCAvAqsizD6B2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=duOuJpmn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D68606A31C
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 21:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D68606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=duOuJpmn
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b945cc4a6so2636468eaf.2
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 13:56:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680610; cv=none;
        d=google.com; s=arc-20260327;
        b=hBp3ZoArPh/CDnMCoX1CIFJKxwtH6VNE4eL1bOqixKFB0CO015meO1+fIRKwaTuxH3
         mcDGzn9FwWS7eh3qIulAPlHZf8X36JTGFPc2hwe6sJFrs5wzLr8G2DJ9vjNoBDty3kbW
         7RWF4PRI8UxQ2DLW0NaJlJD7cKLyr0PGSaiZ/ale4iWEDQgkGXo0Nor6UDa/cww7V0lb
         2DxrVXxD+3hEnn633d0thSe1HUjtFb1kmAcWjM9MvSO1/pSTatJRbl24PcPoVbJcY5E3
         RKvF1zuvswmzMALHw36hu6to3d/reOA3DhwolhfwedVz5PMcjs/glIvEt57UYH0pIOKI
         mSgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=FYGjltGd51wLBrHUnlMC3iBlsCptqEF5zVqmrY8++3o=;
        b=Cse6ox8pkD43NRrF+xcMQoLkj4RSboqsOhavUPfyMWaAFiwxutEqUMTyJS/LCsDKhm
         ndbcZdzGEoHFLT20HQgEozbjUdy+0tXgIZ5Yw7nrUL/ArGQIChek54SOZdZFgGNQ22x9
         xauVLDb62awSgGwAG4XCImv/9hhR+4EMMV33S3s1iG7cLNzDthkSxh+5hnpiVyRHPNh+
         C+KhSmINXixHy8fUXhkHdLAuu3f5PQ3wgAhBF9TJj311/LlJdzgoicqX5PKJX+DiYFhX
         XQ6Y1aovopXhzg+RMH2HMsro5xeaGrmuJrTQR1z6mzDb8PjzUl/YMibSymTuZhad9E1J
         I9ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680610; x=1797285410; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=duOuJpmniaxn5FDTgWP3E0cZvaawZT65Fh53Vj+xOXXY0GsrQHaI0W0qhT8InWWo/b
         Blwe6+gefE/F5+riRAgAA2MFUfJ3nL1P4RGACsP0wLL6lquXsw2JSkE7YPnBlWgI8iaF
         9y4NVzQUHIKre3XBlDWNQaeHQx/i0f7ANM7Us/hXWs51mPoLlcGON0fogfWPIViqybbT
         TJMS0zFx/PRbSONlHs5T+dBK4zaFTiZcKdpIR2YdlUFCrmWDpli6HqWDzUrTeOwWgoQ9
         tC+VDXQotuX3kAPftiT45+LLbh48kqO4+kF+zNhhqlPvwO0YaF+PaHFGVLR1gUKKJkOH
         XYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680610; x=1797285410;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=NuBmRQ/YGU+FHj03iC8OMTSNXC+PedWJ2euoSJeTh2WYJO+o3HVDuJbJlqYbfeHcLx
         LRkRz9nHUabfdJzi3HPIcHaLiP/QxWiA7kCGtusuzFsAKgDQLvxmLVfxrpkK9OTstS62
         vgIJmTw7SubgCgNDLYT30voe2nJcUZr9NAv+mmTBoTG480y5Dph9t+N1Qg03hT7eqG2n
         OQErj1rW6h4eMZ2uz8Q04Mn+ODDlxvO2D94gLrttQjN+wzwiFZaxfWOWKRatCGk/D7oj
         9IAu26qgL0WnKTh4dE2eWFbiHIBS1EBf2OCvVVN2z1dNmd/f5/mWWbAWbhth2FnyHy18
         oD0A==
X-Forwarded-Encrypted: i=1; AL+hErHEc2Vb29p+i1Rlv0BIrmGcZaVBVf5HownP1b1Yb1R0CHIfuYFGcnTOfwe46aDFC9bbR3PJ+yg++7rQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9WF5UdFI8J3ZwS7SKA624rLb+4124lVpj5x8Utm0FGzjXs9VlE
	co32cH00N50JakBU0cqfBpFQJqJxB+DUxxCBbWLkqQUi0S9RkOLVZHob1I4SARy96uGnoTI6m24
	/1VnVHXXUXrifCOCVtmY0pSmwklg9yYe4A8qHzUHNQ7ch5zF0MOUATZm8
X-Gm-Gg: AZFdTZc795aaNCUGDmbxwrZtiVC73VbfFz/nb+61Bn4qw6QYK37DLQ5oIVwF9sIS4RQ
	+1m1uDG8VzZ6uv4mr8ZEp3qiYYN91hGEPQAEeRsbOtjuVNfq8S0LLEGnQTqhIPz3BBDkEr9+xJs
	7M58B6MZ7mVGz//OQdUyPtQ2I91Bzu6EdwR3uuZv1Oi4F4nrzlLXNEgKex/9MzuoLnCNG1gwmoG
	obTZrzcbU1sKtzr2wRth7/Yopze2D9RFOpT4IdOCa0CeM1KBoegBmuoyqRfxcHZk279T0FFQyNR
	B9F4LoOD6bILaVr8cOFyXAJs1u07zywN3eWps032E0xybpKwLoQuq5lOIZs4JAaqUkthXSZu85E
	t63sQroxRlZe5vn9zbtUkScmQ+J7IfgDZPNaKORJMQm7UPuARjeZBNdprmibRLFSp3w5Y+4mC5U
	S5X3/dXQ==
X-Received: by 2002:a05:6820:2219:b0:6c9:80d8:a1ea with SMTP id
 006d021491bc7-71bf208599emr10159010eaf.39.1796680609671; Mon, 07 Dec 2026
 13:56:49 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205134700.13799-1-serhatkumral1@gmail.com>
In-Reply-To: <20261205134700.13799-1-serhatkumral1@gmail.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 16:56:37 -0500
X-Gm-Features: Aa3M54oLu7kE3NRFyTeeBAbZ5LkHlXDAFoC-2AjuKrcBvrrqN52BupNbdGhjsO8
Message-ID: <CAHYDg1Rw2J3L7kRoH3vk6oaFZu-3VCM0Ohh4qGdnDUXY6r6OuA@mail.gmail.com>
Subject: Re: [PATCH] RDMA/irdma: Clean up resources on cleanup_wq allocation failure
To: Serhat Kumral <serhatkumral1@gmail.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, linux-rdma@vger.kernel.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
