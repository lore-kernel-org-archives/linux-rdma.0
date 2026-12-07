Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603684;
	b=NEACqLVQ6eM3UWlLfshWMsSUBtVw7LT2IvkdYsPlEszw7IsJot5YhBcHXGgTU7Duy+U2
	 /+e6T9vFth5BdLbw+MJHabRPrQ5K0onccTganaJTH1rpj8DK3DDYcNF8MQBLYou3xOiYc
	 4IlQll3NAKoRyoqRxc/yvervuTrDMw9GqeYdVaMgxj/GOBr336YMJ/J+fjrKtTHf4ZXYq
	 nsK+8yi0fj+3xS8WxyuA9ejHuQ6I3BBB5Yw+WYL7DMHJiixK6t2COfA6xI2f0YhrSb1bc
	 MORFakR1H5A4/EDkrNYnd1jiI3/Xs44Di8OfwVyEZeSmlmaM1f4A4x7qTGzz3An+LCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
	b=BCNd92k2xH9VSxVwZBv6Rt6BWJ3EQ6eF3G+Bk7v7OBN4Nf5ZmCHIXhqw+/bKIympbr1u
	 431SXrjBpts8nxofKlJwmi533HbHhPsf+ENvsSb/OKPu95fOyqgZrSO8i3Jzi8nqu5sdu
	 FYSbjMVYbOtCYlxGrc6B/wqROsBZkg03OYrOez5cFmHW+my7B3ORnPjSbzJiYde+z9i4Y
	 DYv/Qh3nciWowQSAaULhhfzVYmQDcePc6PE/P85bSantRHt5R+N1z/1j0ijnNAtG4ngym
	 kVw11k/HkyT81JNOMozQvy8XdfEUkL3ybJCmPhlSTfx77L18w5rCUSvw9JTs4L9zkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWoqVzj9;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE44E606A31F
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 00:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE44E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWoqVzj9
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso4002779c88.0
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 16:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603683; x=1797208483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=AWoqVzj954qOOll2SzcYm48EP467aiTyWf/xZND4T+g5SmgUf/rEiCiI9pI1ZNxefx
         XkMzS+5zEBg3kcQ8I4LjhzufIRFbEecpUMmPJM6eOJeufsciJ2H7VR+BF8Y5gYrCB6BZ
         cEVSKjhRoAJ8UGpnmrw8dJ3iKojd8e/wNsNoW0vmGwde3MvJRrfKpYCGDv8eE7TrgAcx
         yUgdvM9gWyGcjwtQ0VITgFUvTKD1ma6ehCoHD80nzAxyN0DeLu7xT6i8JETHoWy+0MeG
         kAh39c9I9rmxxVjgPPxL8FiJi3gcPqHT16VSOq7dgRXLeA9n5tIeDDLqr0tFH4PMdLBS
         QwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603683; x=1797208483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=vNNL8vyV1IBD5/Zv3sp0U3W2Om6IPlCMyrasNT/UjgiHBxn06RPcc8QuOdeqi1dmHq
         Bxgq3P1yzhlVuvpowLxnIASgTvqmmlP6Q5ORBgV2Xk5pdvYsG++72ZXq2LMshhTejjk1
         fln9BybcUUYtnNy3UVgXiEaCvujeE9GkFfOdydTxqMbgakgU2DbaDVEAYlpt36LDb0YB
         m+pSbY65yhHDmQp+Mt/xYQYG7MrZYSelc7qGaMDL8K7eQETH40q8RuqDDXmLm7X1fFGx
         XQqc2Cs29DrwI2f7zcNN2KTcxkAlmrfuAHtP/IZ30RBGgeQN//srwZ5BVetCGOhNX1vN
         vH4Q==
X-Forwarded-Encrypted: i=1; AL+hErG10IvnNlXjZfj539TVocLBo9wc6n1wPNWlMtzMvEd/o3A1I3tvCrX2s3Vi+Mw2oC68NVfoSz17OMpi@vger.kernel.org
X-Gm-Message-State: APuU4Z9iwPEk73R0r10wwXY5BZq8jT0Dj2krD/Aq+1Z0Dfv/X0evJPgH
	sYxU9V0EhrIY7Ns587PH2DM9oN58fYT8hxXrH8eDW/AmFOxE/p7g9DEfX5Y3Nc+w46f5maJ/Zdp
	XRcKzmZ0sRg==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b5:3444:f158])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2313:b0:1b5:2988:eba7
 with SMTP id a92af1059eb24-1b5d7125d78mr8875041c88.41.1796603682613; Sun, 06
 Dec 2026 16:34:42 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:37 -0800
In-Reply-To: <20261206172233.3911444-1-irogers@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172233.3911444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003437.551965-1-irogers@google.com>
Subject: Re: [PATCH] IB/usnic: Wait for qp_grp kobject release on remove
From: Ian Rogers <irogers@google.com>
To: Nelson Escobar <neescoba@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. As Greg pointed out on a sibling patch [1],
using a completion in a module's kobject release callback has a
module-unload race under CONFIG_DEBUG_KOBJECT_RELEASE, and these
kobj_type::release follow-ups should wait until after v7.5-rc1 anyway.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
