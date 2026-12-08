Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746779;
	b=YPZpJfesc5KfIuPiIPD7F/8CJKNeakl+BBtnDmncTtg3PeGaljy2yM6fQUNL05u0sGAK
	 DZiceLwHPH+9qih/RlrtmjqxOGRYkLNADo4ynOoGLJTJ3OHcBnm4uJIOP155Ry76tPLUu
	 VBAbgyaxXCGhFS9A+coEio+c6WCcAmJRWt98H+5yWt55bfcdQH0jVla+D1x6SGskCspGs
	 8+eUj2mqwhxufBG9GaLcmCiNKEV2pp7DQG4CmzlqL61gZWz1dKq4UcjjScajNo+9c0T4a
	 bpIQMKHX47gB3zBBKpr2OTJO+lwiu15A+gU+dl7rWny2HXLhLOhZuql5JBmDSa20e5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
	b=K1JFkrrllzCBUn5xopJxe4LNUByAC8TVubgkcLKteY7w57utDA5R3hidWyn5aKhQ6vXJ
	 PvT+iMblolyNJ2srHP25PnTCB0UPOibBV95sj6j6qpTEsovcfDLrxO3OzxMh/yJrw1EUM
	 I6tGyhf0xebZNTicnCo7KzIQNvk1JWU20G2+eeGD8M6VQFqfMPGii8zRFhwxas3gXOR0D
	 7pFS4fv75ZfAw3hZg2TvODDJJf7/js3mdzvMoeI9MswYCs1YRV66BsQGgjDqydVlq3gia
	 0+6U3HoH8TAHKFOaoWIbIlUdo9AoYFF5FH7E3E5hirPlymU84eicRke85DgMRXV8GyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEF+5NsE;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A47C606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A47C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEF+5NsE
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5cbc838aso108395281cf.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 08:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746778; x=1797351578; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
        b=QEF+5NsEYOTffI42JF/Y4Syr52aw0a4msi7h8tzHV2HQIF8J2A31oFpCwybiu9fY1t
         jMMH6siRuBr5OfjKR4k3usOIlQ8Xe4k/QKIWXDeCxvm6rRDfOxo+ZMuKUt6MLn9qhA2S
         iVHrl3npHUNAKJi+Gaa38mwj5r8EPfTvZ9qYSPRC2MJ7/30llde0cmowP2eFxfQC0SZy
         74WL+6uCo7sJcX00IuTKABuc1NcFUU4ieplbNCqZNr8VMB0C/EqcXc52M3Glsoax+bQG
         hogfYe68In1IHcQaUQolLwQIdvubBvoPX5yj1XzCKxiufXsNU45KPmFUeUsUh68bdfvx
         tdvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746778; x=1797351578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6DgbpVo65oF4jySl9UQVamNbOibDcTToOJZJKfaxtA=;
        b=jznZh+Rhqzka/Bm/745TNB+N6ceN+whi37tc+WN4B9Qsg/Geyv3ZpAK1YXzhySvJeZ
         PYbgX0KzK0V6Wmk5o/ZxtjNTtouaF6L+6ty/EzEgK8MxJ66bHCaLuxDXRhC8Y7XLSZKc
         XXvY226+NjVvL9LHtJOihhjTYbV0GbqxjWNyM9m0HV6zBXrIMobrqRjUBc/k/1SK6SK3
         xfIY1oBViJjZ3ay/fJaMzugz6epJfacR4LetJFEa6hMyvPh89bsS5X8Vh1rn393uqZL5
         KA+UnEWf3mPuMlUOB//v00ZmrazbrhHwgcVwkKpRZ8BasTTc3WmMJFJjN3/L/IQ/k7xC
         iWjQ==
X-Forwarded-Encrypted: i=1; AL+hErH4YjXc/+kg56I6R222E8tmhIXwPmf7YsHpLBPRqWnVnHmDV0+HXXOEPXgOUwQAFQAoSK5fP/6cEAQ0@vger.kernel.org
X-Gm-Message-State: APuU4Z+SVl0WyvPvq2VIzlHXVV6EHueYHFkaDmiVQhfETlMYm+huOxrJ
	ksLDR4lKCLh+TilCLp1Nv+AjKCky0RWjkX0FxoMSA8nMTYnJR41J2u3f5PayjbMdAOSTe8T52Lh
	DnpfQkbsOog==
X-Received: from qtxu13.prod.google.com ([2002:a05:622a:14cd:b0:549:43f8:a436])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:40cb:b0:54b:6814:ffd5
 with SMTP id d75a77b69052e-55e38d7efd3mr207544481cf.48.1796746777977; Tue, 08
 Dec 2026 08:19:37 -0800 (PST)
Date: Tue, 08 Dec 2026 11:19:37 -0500
In-Reply-To: <179670014294.25670.8244957379947486146.b4-reply@b4>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130031453.15554-1-mdshahid03@gmail.com> <179609503866.3146.730672463716113079@kernel.org>
 <willemb.2289dc378a528@google.com> <willemb.11a26608d0051@google.com> <179670014294.25670.8244957379947486146.b4-reply@b4>
Message-ID: <willemb.37fac705eab8@google.com>
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
From: Willem de Bruijn <willemb@google.com>
To: mdshahid03@gmail.com, willemb@google.com
Cc: netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com, tariqt@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com, 
	ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

mdshahid03@ wrote:
> Hi Willem,
> 
> Thanks for review.
> 
> One clarification regarding your review: should the discovery and testing 
> information requested by netdev-bot+sinfo be included directly in the commit 
> message, or would you prefer it in the cover letter / patch description?

If there is one patch, no need for a cover letter.

It's best to include in the commit message itself.
