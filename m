Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920627;
	b=vpLy4WoRshL7LAJCWULJYva++TggQBHg9WUrOrt9MW8XEn91xlmCY/kl9VV8axOV2sWo
	 oMnWM7/jhcK0XPgwNZS6bDmTVAErAWCieCO2X44sF+DYkYGFfww69R72npVAv0c7hn7XU
	 Pvf3II5iNL95svp3BAJ2gFnzZ/Gv+wB0nLRXm/f9NMIPw/7Gv/TKvIPlgsnG5k3TLLprV
	 W2scuG12b4Q9PKl/i6sDxhhelWmvlWQo2SDfbcptuh9Bk2BTpF6Vhio4Ki2CQdGYpz5M+
	 cV0p8/VjLTWMejq222alCfVm9wUR2s/FmVNyNeC41Hf40CWTVUY7afca5PZlhknAdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
	b=XjBZeZp3fkSBBxs9CCGIWjPEyp8hiyNQHKUZb1VTm4d/ycT41H/UzCE5GjSwCcdO+r0G
	 UhroMSKryfQo7GIgvAg6AS1acQUqIpumkUZiwIeuIWYQn+AOdSLnn7IWmcCkO452lkzN9
	 IUDqnRbQElmHwiTjUWcqIyAtIM3RyygkpJywgxWRlJnCK2WeOOgt3oS6rHqGHqDEXWkSA
	 LZnL2izZ966dRu2ykm8pwnx7+SZSAPgT/5Cg5BNVaX4KQRS7Tq55ldintedg0jzBLfDJj
	 QhNBrTW83wR9+1mtVygxAUsX8g0KusfGrLet5bHkrblhkZp3IUkG2CKkAMrjXzBZNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D27606A327
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1598066b3a.0
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796920626; x=1797525426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=OPm97uygB08C9VicNIKp6tBeTtGzgaNpxzLJHb+drpPDXLxVGtT7K4WB9A2u1nSuVY
         hiQQSuRFrb4EjWPqM2AnzbMo9fMZ5DkKCkWjtjN2hTaQsy/OfR7jTueuxHN5cSMNyeUN
         t3zbzCOTSprr5tMCrbNTRDrQfAXw7+5PUclO54g1OqXtht8PME3EDwPjL8/cCVlVbW2b
         1PAMtlPuTdXkICagEsD9waHtW78FC9axTnrMTE/8yklFqdVwTPv70y/LV0h2ahQ430K9
         SHOSYYyPdo6ytm7X+SSAB/MU3wosvVaZBCmjHJez1gxx6dM1FurUTKROtSdsQ2ARgPn1
         k71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920626; x=1797525426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=K00Y2w/56UPwNKk8powkrm8F0mijnEkT+q29HGdcdXPyc2tcXLEbr+rjU7QzI+Mh8G
         Q91YNQtGDPA0+M91R1zaCwz06I/+waEvAINxo3rXvLT2G16UFBJoOrjAe3N1GEdPMPw0
         DYEjM5WBuCoJUUfeQKfA/fxRuR6wKzWVqPQgeMvVDdM9OUjccuTMDp88lDgm2xcFze+Q
         lz8nK3YnlkEpccHqq/Ff9B9W+pfeCh7KfVSNgtYxDjif9h+R737xT3fq43XeDVl122He
         a8pN4pcB32fzDQJJMw/e/zFLswTIPl62ZEs00fwP1scKHTxU1eO0BvTU4Hn2ihHkItvm
         pVbQ==
X-Forwarded-Encrypted: i=1; AL+hErFOHr0O7Z5ooNtiP/lPJO8NDLKjvZycptzhocw0lhLGNz8q6Mn9UyG8CEoI1IN4eo3HhQu+Zb7eTrGG@vger.kernel.org
X-Gm-Message-State: AB4q+uEo5O+5hdux0avubUaIKeQjHnSCerMaZ0huGClsQSACq7+R/TsN
	wRYGDXqObW2v8myb6f+Y+IjCj7VEY9Ua9/txm00fEd4VOWa7dBbMcGUkPfNvcycxMwfxyL5geC0
	2ZBlbG0UgSXe91N9LNpk7oDRBMPH2Qnv37lXc
X-Gm-Gg: AZFdTZc1IUAYQqM7Yee0P8d3+TXCl42Ijy2c6MvZYwQuTxM6Jzrp8KLkcz2jzwAsF1u
	9U8b1G+YmaAHV8/XGs/A1apdrnyJ5dC0abO8ymVbOB0sUANSL4WzFGJ1V+cP9g/nOYOvkDS//Wc
	9En51xjPT7DbF4imn2M6/KK+9hBwTsaTwL+7S+qrSFtBbtJ5CuPpy0wkCbxrIReKXJ2w09jeo/O
	hNQGFTYeAewG3kWVSSTtxHwU1D4lS9zrpCoovIUGnP4O96N5v/NS3uppLfWWpkLppx905qmgsZf
	yY0g//fZnrhHPnFkJS1S+HgHk7CQ7mnUaQ2vJhBD/rGJII17Sdef43eEsXENsCBZ/ClopS7fjl+
	DgBAWdN+N22kE/uukjwDn7TskTBBva5fn7MH1I0I=
X-Received: by 2002:a17:90b:3c8d:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b86f102427mr6716092a91.8.1796920626078;
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm911425a91.5.2026.12.10.08.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2D6FE3401AC;
	Thu, 10 Dec 2026 08:36:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	idosch@nvidia.com,
	willemb@google.com,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Date: Thu, 10 Dec 2026 16:36:35 +0000
Message-ID: <20261210163635.106131-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

v3 is posted with only the RDMA patch, for rdma-next. The IPv6 source
address fix and its selftest are dropped, since Ido will fix that in
net-next.

https://lore.kernel.org/all/20261210134729.4294-1-tmenninger@everpuredata.com/

Thanks,
Tim
