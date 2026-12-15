Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348031;
	b=yHNG524pH09zzg4jLbMF2hhVWvJcESVK/pKiTZpqfWTJPEaVcoiL9fFsLj7QUYA8LaEa
	 Lshj85Tctl3Va0U+kP0sLyPdgFgmCF96DKfQmX+DJj/ltvJ8jJORJQGmmdsphusvF2L6s
	 NY04gNKKAqoezn8+UqppRR8/Q3Et18Fq5atbXly7Ra+qLyT9F1XITDMEguNFk1R7OM5km
	 buSXXgR/hpB97CyNGrX964eV6dyZ6WKLO/by6sMrpDalBxOpukTeTeZdZZkVWQmjcwGlo
	 5jGHOncoVpgt3zjIrLxmqamfSoAmMLAf00oLKhCPiTiu3YdC88g/kyvu0uNWqt/OOzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348031;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3k5LQuPqN3i/Cf+P6z8sJl3lN0tOpAFpi1dsJULe6qE=;
	b=VPpgQ0DltJT4AUXSFOAi/pQs27bbq/V7f162dcwH35wXVpAnkTlpHTSv7yHk0Ome/c3G
	 MyuBbL6SYqxY3vuR8S71mJck3RUtdTViBxD8exjkO5gKKLTailsaEGX+gqt36X98ma6lh
	 auStwVOoa/+ohkamxJxzhXqbJqq5GgwRbXFuLjvB2ChgPaNDLeYxUCSXOSihSQS+gCAPC
	 LBocrfuZy+v9tVhNnRDOXz/RI5fIRgm8Zj85AMqJPYwC5bLKqLAyUHFIUHAPMdZA5yJ2q
	 acthObocueFwyqMaglyqWPr/RqDJo0w2tZmB3gD548t/8r+a1KRYgxu2K3KHc1RXirw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFu7i4tw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD4A606A321;
	Tue, 15 Dec 2026 15:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFu7i4tw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B661F01564;
	Tue, 15 Dec 2026 15:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348030;
	bh=3k5LQuPqN3i/Cf+P6z8sJl3lN0tOpAFpi1dsJULe6qE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DFu7i4twRxNuXPM+2hYgWYkbR1V+K5mfbM1UjJ/Zt+vNaOyWasXHuyrMFxfP5T/iA
	 7QfobDym7e2wL8tuwLOcUar+ElIsOQqZhpMmuFtXNsujwghWok7qXBIz4h/Tg4sEv8
	 749F8ZnQ6jVkfcNS8+hYNNJ0QHb5e0pw8HlxSMQYMaRk04S0/Xp32f8wIfiULWWiUU
	 Qk+NcDosNN0i28PaaHIb5JVHVUv2AfgRnCmFLN9UOKN2r2RrcDBZ+nvPiH7tOyA5mN
	 T+94qWb5s30dejVYRbZp78unDzzev2kvpCtcdf4m2MkThpCwzkE5PtbiEZidDN/3bd
	 30iSTueZJsyDA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Daniel Wade <danjwade95@gmail.com>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>, 
 Shuangpeng Bai <shuangpeng.kernel@gmail.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206065723.147-1-danjwade95@gmail.com>
References: <20261206065723.147-1-danjwade95@gmail.com>
Subject: Re: [PATCH v2 0/3] RDMA/iwpm: fix the port-mapper request lifetime
Message-Id: <179734802604.95998.6910978803929481798.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:20:26 +0200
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


On Sun, 06 Dec 2026 17:27:20 +1030, Daniel Wade wrote:
> Patch 1 gives the request a single owner. Patch 2 records which reply
> each request expects. Patch 3 uses that to keep the data inside the
> request, so no stack address reaches a netlink callback. Patch 3 needs
> the field patch 2 adds.
> 
> Only patch 1 is tagged for stable.
> 
> [...]

Applied, thanks!

[1/3] RDMA/iwpm: fix use-after-free of the netlink request object
      https://git.kernel.org/rdma/rdma/c/6c1cc9c16d7070
[2/3] RDMA/iwpm: reject a port-mapper reply meant for another request type
      https://git.kernel.org/rdma/rdma/c/9fee221363338a
[3/3] RDMA/iwpm: keep the port-mapper request data inside the request
      https://git.kernel.org/rdma/rdma/c/65df1df456f7a1

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

