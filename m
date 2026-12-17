Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499718;
	b=wB5nTnyGUpOyDPmrDYaw/Mz5WtksOI4UP2eLXm0JSqU1SsWIL2lVRvynL99O83ZQm4zR
	 dNfLSc5BQibo+UdLf3eJkKhn61TU3UksdB+rc6FZM/8AVAizk3bPzYVZXbG3sNqdiwZrj
	 zTJMdsCyd6H0oxI35z/yf5z5rCg5/u3li2dE6zbbCQsizAXPoN010CbeZbqmIsmPhlZng
	 L0EDZZh12uRHYQsR1wIgmjRmQV6dq8y0QkrE6iqwQ5HnO8Hy2NmPIndE4t2dwhmAua2G5
	 8ZrepPSohojOM13pKdIsBsoRYJ/PtmcJ2wljbbpPTk3vT+/Y5mudd9DoMy8cudcu/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499718;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fO6WLGh46bns/fM1WMT6KVHXv8G/20zsU5CXNVwOfCw=;
	b=lhTUmYM+trIOfy2c7m2mANIMKKI08Cm4olfol/QxofzueFsgg6673LhkEZRMqdyRQWPV
	 bp55ZBE0rCcA7bfPqIAhseb+ExaM6N3Co4ZekHi/Hfa98ypeMU4j8uiwSAMO7ctsv1O8J
	 lcHgjDoRLbZkVxO1i8pllFjJadk2eRUYuXLNpj67ZCW0MALg1qFWuPevjCe6EIFV/6iQU
	 CcSnJ1Zm+lNAue2ldppj62qC0WvKbOQp4rzDHlbg5ab9g7bP++p/ozxEjjZkTebRW/znw
	 PUJTyTvmwck2PI84OAmcoCohWede+s8RnNHj0pn6nWZyJzIffFQhfaxtypztXr2zsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfk8yKP+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B4D606A329;
	Thu, 17 Dec 2026 09:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfk8yKP+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21D01F00936;
	Thu, 17 Dec 2026 09:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499717;
	bh=fO6WLGh46bns/fM1WMT6KVHXv8G/20zsU5CXNVwOfCw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gfk8yKP+PjN54Ru7fvNWh3dYed8Ox63ytkCxQxGGc0c+FxjOh+4y+hjUSLFDCvS/6
	 a0rIipHUwjuUQpW+QcpeUslKeiQMUkM79ruCleG1hN/GmfRZh49cDBRlvEcNSFv1Y8
	 0wHIrkV8rxFEncMtX3wRNudDpNLLmxLAn2cmqQHDg1ZZlfLpYjinRe3hDU05YmiLBX
	 PJezgNeEaC1Ye3p2QmxO/bafqB+zj5c93cgIonlc6mVpXoDFDJmRzmfOC6KSENIm8a
	 WOSANBbbBm9pHiBljAbQdFPqfFgqRLmuKqkmPXHw+2qmCGzk2cmumR3p9GnSPiad7A
	 M8j1DwsYF2gFA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Weidong Wang <weidongw@illinois.edu>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-kbug-l2629-v1-1-4db4ef27a31c@illinois.edu>
References: <20261211-kbug-l2629-v1-1-4db4ef27a31c@illinois.edu>
Subject: Re: [PATCH rdma-next] RDMA/core: Use the checked ndev in
 rdma_read_gid_l2_fields()
Message-Id: <179749971277.462697.15257715025831824870.b4-ty@b4>
Date: Thu, 17 Dec 2026 11:28:32 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Fri, 11 Dec 2026 20:58:27 -0600, Weidong Wang wrote:
> rdma_read_gid_l2_fields() checks the result of
> rcu_dereference(attr->ndev) for NULL, but then reads attr->ndev a second
> time for netdev_walk_all_lower_dev_rcu(). del_gid() clears attr->ndev
> while the GID attribute is still referenced, so the second read can
> return NULL and the lower device walk oopses on dev->adj_list.
> 
> Pass the already checked ndev instead.
> 
> [...]

Applied, thanks!

[1/1] RDMA/core: Use the checked ndev in rdma_read_gid_l2_fields()
      https://git.kernel.org/rdma/rdma/c/06010a3da451f0

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

