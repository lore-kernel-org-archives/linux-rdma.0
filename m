Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519988;
	b=qJjbiVrG/2KAUM2kgTKIlqXvNoWq+zL5K8GWG+otYRiZtsFpW3rGIcX8o3kS99EyDCxv
	 4232ogDjDH9A0VSYUndQqN/2bdBV9FgosbHwUkBAyJ6LbJcFK+84rSGcyfriScIZpBl9I
	 YE2gOjfSxq6g6JXKy53BVbjqgoIKDYsXjXYzZDRUxQboR53SETyvr68i1ebaNvfVT1zyx
	 aR1z4S5H3uEmqF3LrTCVtuPMtoQMgVXbh8mN8rDU5lRmT7H1nxriWR4JucbdptbZNcpcU
	 4VwU2xsjkLTaeRsa52dpEWOPS6jGV8FM2ClQX6qc8gIE53kHWASl80SQ29pY0dae59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519988;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Tj13Mx4MU1NwlfbUdMssE9iC5tzoeAta+zgcsDROymk=;
	b=LiicG4khP50g4scwtp51d0PEn1CDKxh2J56djfLVCQlEojEUyXXql/mN6m0IgnSUC+ub
	 WmSiOZF436X7SmHivPNhmU40Rm0Mbwt27scNhHdnq9NLdkZ8AsUS71F7UZP1xceamkG9w
	 Vw6CEtaQTWeTRSrZM5VE/SuRx+gAZG3eXXWMr6cmdBdWUUwmVxTjmTf7ivTZp8rLTLJxy
	 2awBaJ80bONdfyUTJEUeZhnS6BnDk9EOhjK/EtBqLogekOGndlFshS9ZOsO5fJyYIKsWq
	 CcnPMjyJA+ZqJouTER9/ZPytnBAJ+sDj5YzV0RnkkWDIT5keK/Gk8b1o9RcmHyWapJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZKxe9nw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFDF606A32D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 15:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZKxe9nw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323A81F00936;
	Thu, 17 Dec 2026 15:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519988;
	bh=Tj13Mx4MU1NwlfbUdMssE9iC5tzoeAta+zgcsDROymk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cZKxe9nwH1U9jjJhpy4QgevCLNZBVFZbRv0KHveeKesrh8zQrsuQia4nKPVFHeulh
	 L3wxjorTRk54XjEVDnKuE0U2iAiMr25gLNWUtBI0WKknHk1w+UbclziliYLMRcX6Ht
	 o5iTEoOOBMaP64LEz8rHZgHXALaHCXZ+BmE7vyLIjpr8D2EJfXswVQOLT+G7QCsGgA
	 yrdd5SZrkAaihfusyR8xzDmDhYBZTcv/HolRJx/hms/1JJ57lCczmo8/8XKi5cq6A6
	 7MGR1aRLNEoByNqSQI0OAHNWK8dUtAK2vejZs+yhpkaVnquf7LM14habY36WKdFU5a
	 /gFkJoKDEYW6A==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, 
 Michael Margolin <mrgolin@amazon.com>
Cc: sleybo@amazon.com, matua@amazon.com, gal.pressman@linux.dev
In-Reply-To: <20261216083227.6286-1-mrgolin@amazon.com>
References: <20261216083227.6286-1-mrgolin@amazon.com>
Subject: Re: [PATCH for-next 0/4] RDMA: Completion Actions follow-ups
Message-Id: <179751998375.743933.18064492559324435842.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:06:23 +0200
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


On Wed, 16 Dec 2026 08:32:23 +0000, Michael Margolin wrote:
> A few follow-ups to the Completion Actions series.
> 
> The first patch merges the QP attach and work request trigger operation
> type enums into one. The existing remote write type keeps covering
> remote writes with and without immediate data, so QP attach stays
> compatible with existing userspace, and new types describe each case
> separately for devices that distinguish them.
> 
> [...]

Applied, thanks!

[1/4] RDMA/core: Use a single operation type enum for Completion Actions
      https://git.kernel.org/rdma/rdma/c/1885880dc93472
[2/4] RDMA/core: Don't require QP attach support for Completion Counters
      https://git.kernel.org/rdma/rdma/c/ec258bf39b8ec1
[3/4] RDMA/efa: Reject unsupported Completion Action QP attach types
      https://git.kernel.org/rdma/rdma/c/63add7ac67da8e
[4/4] RDMA/efa: Validate the memory action length on creation
      https://git.kernel.org/rdma/rdma/c/80e90eda17fc4c

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

