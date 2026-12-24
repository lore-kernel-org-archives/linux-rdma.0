Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117363;
	b=exwr3pFaUvlE27HwiTE4mmW/AcbFwtnbPhqKfAd5rpO/Ske729c9s5VaBt7HE1YZ/Nh+
	 /NwC02zvbtmrM27z0ze00DqQCcbM16dpqLe1FGAgXUuUhCp1CdVvujD4yd04QRKjEwGxC
	 uHTLHxmp+cCTIfxCDQoQT0+beljxp9lmmVF7LaeeYKSHIebWsiI5KfSgkBo/SjLutnumP
	 7f1pOZQiQobiQYpCo6Rqdl77PHGSTuXeuH7AQQmlDLNJZRrYklbQR0tlxF1Oah0EKTuYz
	 ZF3705jYo0XcI2nqsNHX6cB7rvM8n813Td/5/Svve50+nvHgVu3mma2XbCNU5dRio+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zTvddCGDexwvjivCR3btP6kiGQqkpgs+9eXVvtRbCWU=;
	b=MekhB6ce1KxwmSW4xvJ0eamAZSmOvhpPS1zQCwhRbyuIQoLcMKg+FVQKZqmH8UzmEK2h
	 1UPJokMHjTN5qKZbnrVxaBGEg5Caq49zkzp0A1om9T23aV5C9SOWpDpcXjaotHVzrZ7sX
	 /iBDLGH5SpUlEPLG8tBLgVnULz7Qdp1FlfRr5SRoZEIzkYD0RAril6Y6833JJOT+vEnQk
	 urdWhbtxYfpaQkXy6UKRi38p5geOMYfaAOMw5hy28gAQ4G3S0cEAig9O6Hw3qywUj6KEh
	 Zs6hjy6SIQSa0k/Ll4EBDdZ6hBM4ZRnyziZMMu/1Lgomn6FhnKADAbVEaJ7Xq2MvqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQXP3Jul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B801606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 13:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQXP3Jul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE121F000D9;
	Thu, 24 Dec 2026 13:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117362;
	bh=zTvddCGDexwvjivCR3btP6kiGQqkpgs+9eXVvtRbCWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KQXP3JulfUdY9Hg1+ugmw+zS/uQX2tewyoU1SwVe1epHjftG3qF99b4PsgGq61hjO
	 ID4XCCy0RfR4VWkIJoLId4+esfSggD+Q0F1mfFemjj3brrhCEpfjLaAdpReuRUpjT6
	 zNvAmeA3dDhnVd7R1xLJwpqKDDvUTqNpddH7V6WnpMOSspYq7RJsEjGJMAqZABehGv
	 N8clfbYeA8HCY1bqJdZs6PDWusoc87zfk4p2+Vf0U48Ccfie6mx+Hjaq57MxE9pmKT
	 ZxI8zjLZsJXJHHbrfCppwWtmgrwynDpGHtnf7UefG8a4hSwJcIi/lnKgk8+rWPqDal
	 qZI28ZMf0ysqQ==
Message-ID: <sashiko-outbox-287340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Complete the interrupted
 message, not the rejected header
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-siw-reject-hdr-v1-1-98df58bda6af@jamessawyer.co.uk>
References: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
 <20261224-siw-reject-hdr-v1-1-98df58bda6af@jamessawyer.co.uk>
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
Date: Thu, 24 Dec 2026 13:02:41 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-siw-reject=
-hdr-v1-1-98df58bda6af@jamessawyer.co.uk
