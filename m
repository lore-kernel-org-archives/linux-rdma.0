Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535891;
	b=TrqM3mf3ZD+czsnCOuV9nSYz2arlX+Zk6uJfHPfUo3i1pbxCqdEyhspw2GHtxz6slkbr
	 SyOFQhs68Vgp4shYJhz6ydFcdBTUycV8akVY63OAkX6zPYw5STC16J2RKMzyG9IqVFzXg
	 RtboCJ1v4H3ZZtXjSrG9jlov45W4W/hZ5xmG2loOy0D6qqgQgQaCRtBp4cFH/0lAp7RQa
	 vggU+iTF8Ay1bKC/4aCfWqn500f04yd09zTC7WRrGrp+SSzQMelh7JHqUOpSJZqb+Dk71
	 Icia1cKMyBOZVArlXHFmO/2kAUvpPgHJRILRF88ZRyfKiR5HqK2VaFnXm95JOx5sbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+APQ0hYRxU+lnQJoFlCD2X0p6t7xzpnp4ygQOrYEQE4=;
	b=U5P5/pQGhGQkie8D1Qqb+l27fZijgbRHTeIjxqjPNnp1qPovuJ1rt1Sui+Nxtq/XHfi9
	 E/VdAIYZFV4JN/jjyE/KB/ZIucB1L+yTku/xMSPSUkrUIzwGYvMyRnHi/DLT8ceqpgqGx
	 NwJcmv5DU7zo6tA/EPzgpZ5DW6r4ul7Cf/IXepllsr2nQMk18SdEjQ4Tcb3CZQcUc8uDe
	 tZOKOKBNmj6o2mi9F4dDRL5UWNwRbuREs25o6iZIy9GFFpuCHvOaaT9LJeWatfLQrd3C9
	 /3Zj7VLQqeMYalsHCoxH0lu1s9DwZY2c1q0MPJ9nDa+T3UNJFm5kGgtIWCwIsHAYM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD7Z0gWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56EF606A685
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD7Z0gWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE281F000D9;
	Thu, 17 Dec 2026 19:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535891;
	bh=+APQ0hYRxU+lnQJoFlCD2X0p6t7xzpnp4ygQOrYEQE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nD7Z0gWOUBeLf2fv8UDswKV4tMUztsUsfw6NDSlgC3TWooq83mm802xvPlCQREoPi
	 r931HtoN+xUAmr86V6UNpBNPEpmnOBIHeUBQMcaaSa43kqgugYyldmhuZCq6LseQ8u
	 ZOxqlLA4SueWwYut9iInw3iR2QE/7b3IwWLyJLoNl8fH0S6GzFoqU4yZLsP+LU5bZE
	 ODv4x4GS4J8wSeFl49CIMCdM3g+vdg6TbyFH23OrgpIPVxyx2qZqSpWfhZa6xx8jEF
	 mttJEIV7jI/OFQXngKrvWDuxJdOEBaterrowCqaQ3Grq5dTr5BY8Dr/RY6senDRje3
	 7/xOsPIfFRI3A==
Message-ID: <sashiko-outbox-276055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 00/14] RDMA/core: Ultra Ethernet transport
 verbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:31:31 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 2, 6, 7, 9, 11, and 13: no issues found.
- Patch 1 ("RDMA/mthca: zero the MR allocations"): 1 potential issue (1
  Low)
- Patch 3 ("RDMA/core: add the UET GID types"): 1 potential issue (1
  Low)
- Patch 4 ("RDMA/core: report the reliable unconnected device ca..."): 1
  potential issue (1 Medium)
- Patch 5 ("RDMA/core: add the reliable unconnected queue pair type"): 5
  potential issues (2 Medium, 3 Low)
- Patch 8 ("RDMA/core: job and job key objects"): 2 potential issues (2
  Low)
- Patch 10 ("RDMA/core: create a queue pair ready to send"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 12 ("RDMA/core: extended memory registration"): 1 potential
  issue (1 High)
- Patch 14 ("RDMA/core: attach a memory region to a queue pair"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3-5,
8, 10, 12, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com
