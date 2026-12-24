Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120204;
	b=tXnwhnXRcjyLW6OnUdhZQ5DIFCKEnr1+K0Z6MtDowIhnFaKW+hHTT7cZwoFVBYoYY2Sa
	 Z4eSuRCgPxiGHZOqPLSFmkrNgjY0Iz8xj/nhH0FahnTa/eNkL4e7HFwK7lTaerRaIiYKe
	 M1jfeXLVS63TTayTYUItgBjCnpyTptIMWG+ZIpV5osGxLeZyCGzd3qsGMSdW1GjHB0Hzf
	 HBCx/cQp6O4ek9WuaelAMLIfkKRV/R0jXf22r6Gz92NxKpxeUDt7UbrWF0PqpROLoP1jz
	 yKJNCZq4888C5q3sf4GNwxtbioIUJcGkXqRuKUZcWvVv3pYCgYif6zI75c/B40nIQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ff2OffgmkbPvtouFYrpx0oweaVeC/+DipkLI1XyCU+8=;
	b=OzAyaVP+zt7OzCLTyyjnBGsRtclDemutN5YsmHitpYTH8fY61DNmyHbfWLKzf0BMks5S
	 UbaPquXiS9Z1TF5BJ1nWFZolc2nkwoX0iTwDDmIddYbvWGwcgG4riZFkNcODGZWuJzMU4
	 SNwkPd24ghRrQK1iL5dy0ylyl7Z59SLdV+oMxwWsrKwUOsTEkdhGvu4mXVo27AQdM4joH
	 nF26mEe0anKzSgzD4a17h0aPYKpC4RRrGptDb9uRgA2F+fU9nlW975HIvJ8hK435gLV1j
	 t7bYRAhK9aI+4qVivMhBp4y7XLJl9c0GMP7jlvGgheF/wHHbHlcXeXcrbIUy/PDtbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npZpq4mC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53632606A324
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 13:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npZpq4mC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81F21F000DA;
	Thu, 24 Dec 2026 13:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120203;
	bh=Ff2OffgmkbPvtouFYrpx0oweaVeC/+DipkLI1XyCU+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npZpq4mCjonHO0lLBv5kgcufoofgirMsUJuJXib2GqCP95PuEYtBiV4spTvbFGpsH
	 eYKQCZG2hTdtVR2ysjt5TVynu5ZaKVauJV44WHi7jdedemGQeCew6/zbm6YnjnC8DE
	 aBtbEDnCbuIXoOUBC/TR4AF5TmRXoACMWoz6IJDaPJiwqzv7ZZwnLwKw5FwmXuhpno
	 b87dZMFr2wVbdxe7t1uBoSw430ccIJm/9mdnqmCZifXeInmp1OjjFj9Ub0uGHQmXJ8
	 n9DGMAKEs1HMMCikwyeSK3+OjzWq0TuKNjW87uFuMb2iKVLcmAjMs9+Lzqf//0dKZp
	 ldvwvcEKjtGfw==
Message-ID: <sashiko-outbox-287395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 0/2] RDMA/siw: flush all outstanding READs on
 error and close
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
References: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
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
Date: Thu, 24 Dec 2026 13:50:03 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("RDMA/siw: Advance the ORQ when a READ completes in e..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-siw-flush-=
reads-v1-0-b850c41c4194@jamessawyer.co.uk
