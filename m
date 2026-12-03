Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276993;
	b=tHi5rbxVtkjV1jT4sq8E3ZWOyEaLUacQQEfYA/1/nWhswEisXIDM+yAMX1zOuWosH/Rf
	 cdSu9xRFI1tDqH+7ILpxf7BSWma24SWjBTiHnqwwVnY4qTkBLAEqEm7fCqQLQLmdicLyC
	 BbPbTMx6iYIBndXl8edAoKHrKwwe4u/8O2haIopI0l+il5K3oU0Mwl7c49EJ6q8qQLhbO
	 IQux/p7rFkKYI9xS4R58lAUGpDvQIC7uoexhSTzPKnXmFl2MjmZaG9/BebwKRnb4HVHzc
	 rtap6sV2Us3RP4F4wiAlzwb/NxgIITNJMi0POnrMfGaYEmAT0eSugKrmpyNeqY6vF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276993;
	h=Received:From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=2QyVOONVdFm6hJUucAIFhcQkce6+7k1fR11ZmzNZkOY=;
	b=0pgB0EfCDRoI70PqRIENAh0OlIhcnMQUa55IdMp/RFFyJfLuFCucF0myenYUVepnUBgp
	 pPN91jDjvJj8OVZdrl1xSZz+NoOf/vdFFzr9S+QlGfWYd/+dzEcCyRyPAI/u5Yue1J6bA
	 jHOsn+U4pyPQsKNOr9wuJsdruOIuNVaMzAPcD5dVwAHeFyRbk8lPNfjvnPEmXBqeTntnk
	 JHFQeTkgyTtjOm4GBL5SBm6QfGCZzaayU2hF56+XZ4qkSOJRjZjNaH/l0EPxuZ7mpeN/N
	 IBVtUAdfkORbZAI+RgRSYuykdgXrsRDKFhvD822HSJN6BhfjefI1dA/GFKr15xNOuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FF9606A322;
	Thu,  3 Dec 2026 05:49:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E9B1F00893;
	Thu,  3 Dec 2026 05:49:52 +0000 (UTC)
From: Leon Romanovsky <leonro@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
References: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
Subject: Re: [PATCH rdma-next v2 0/5] RDMA: Document maintainer workflow
 and bug-fix policies
Message-Id: <179627698889.830111.17392928277201789567.b4-ty@b4>
Date: Thu, 03 Dec 2026 07:49:48 +0200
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


On Tue, 01 Dec 2026 20:36:55 +0200, Leon Romanovsky wrote:
> RDMA contributors need a single reference for the branch workflow and
> subsystem policies on stable fixes and software RDMA devices.
> 
> Add a maintainer profile describing the development branches, stable
> fix requirements, and SIW and RXE reporting policy. Document the -rc4
> cutoff for current-release fixes and require Fixes tags on every bug fix.
> Require full kernel panic output in commit messages that claim a panic.
> 
> [...]

Applied, thanks!

[1/5] RDMA: Add a maintainer profile and document branch workflow
      https://git.kernel.org/rdma/rdma/c/f05ad59fd619cb
[2/5] RDMA: Document requirements for stable fixes
      https://git.kernel.org/rdma/rdma/c/0a46d7bd7f980b
[3/5] RDMA: Document SIW and RXE reporting policy
      https://git.kernel.org/rdma/rdma/c/d82e859e03efb3
[4/5] RDMA: Document release-cycle rules for bug fixes
      https://git.kernel.org/rdma/rdma/c/3f4b1b6b441b5c
[5/5] RDMA: Require full panic output in bug-fix commit messages
      https://git.kernel.org/rdma/rdma/c/17afb11d810525

Best regards,
-- 
Leon Romanovsky <leonro@nvidia.com>

