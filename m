Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643253;
	b=aEV581ICZrOaD1m7g4wnz9gzuzsqLUCotAR1heAV1sTS0IQpa2jEQZ5sUl3/9wH7MHHI
	 jLAMUmNX1yvwszeeb4mr2EPRD2byRu2iSxGNQhRm4Ys3UAAvEvWHtSCJ/ThOzXEmMbQCe
	 oRQQapA+SKyDsU55hggWsJzkrgn+mN1BMrPu0vzFAZn8bSJ6u8VaoBlqYk+90BVMexpC/
	 Xz1UmJpU+fBIQkjc889MnRY7JqaLylLCkbRyYLLFtSbKMQVYPxXIcexIxLAKwAUI3mgR1
	 YCbYvMunm07OyMeachsxcUI/ZVOf+a68cXC/h0AMYWLvDDsgWmM0PKR/FpV0DT+AGUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d5WKWdc2vwqEBwNWwhTrP9PzASf14fhHHPBfGcNnkkQ=;
	b=O4zZEtZFLDhskVmq6iORLSCiLUdoHSg74TxBg615k5pJr1qfzh/OLcxi52sQ8+ARqBz0
	 pdyNbvl3aMvpumO7eCvQGgMwPsj1shO8lWqxpPeZxyvfLrYqJqLX0hRlvSxfHNkAs74gi
	 sejUS+xl4bOSm4EZjx4zqW0hEXlv14z2e6KVYfvWDVGWwzMPSZ8fhqntFG3TsG/ZWGiWG
	 x0rxacx7VJc+Kk7N+S+Y6JBEXT3gLwDXRBNLHFuvMCVeVNzCuMO4oR9A4VtPZWVCZfEvm
	 VMHOY25MGeF/kP9RfAzygIInw9LWLep3Ph7cgQ1Bv4otOwH1cTZuX0Av1TiLZdM5C0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDAcFagC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF33606A32D;
	Sat, 19 Dec 2026 01:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDAcFagC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB631F000D9;
	Sat, 19 Dec 2026 01:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643253;
	bh=d5WKWdc2vwqEBwNWwhTrP9PzASf14fhHHPBfGcNnkkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YDAcFagC+LFjJ0MOMcoNC6hL/L9LOy626Fu0Qe+6OM9kwGeuIlJTrpTFRoOTiUL0H
	 P2O2m1Mia+MnWdQcthuRqPWZhhs9PBq8HrOFTJg5NU3Ghk9YkbCwyjlaTI2FOMqlt3
	 DiGhDUTmdYPJ5rj9PwcWg2IF9sziA8Sk93Do1fHiFdhhD+xg6Y029ORMefD/T/rBLo
	 esfxoq3f0bHnqwu9x629uNB5lEfNjikP23EfXQTmkZD71CJfQekFf2S0trOTwCUfBJ
	 +3/hDnCTwK6XXWyhdmmR6FkDMk4Jk1TenKUakNdCZPrf+psE9Iux4K6yNVgcwHmLkL
	 9d0/JH7iGf0iQ==
Message-ID: <sashiko-outbox-278887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/smc: keep the read of the urgent byte inside
 the RMB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
References: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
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
Date: Sat, 19 Dec 2026 01:20:52 +0000

> From: Bryam Vargas <hexlabsecurity@proton.me>
>=20
> smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
> producer cursor from the wire without bounding its count.
> smc_cdc_handle_urg_data_arrival() then uses that count as a raw index
> into the RMB, so a count past rmb_desc->len makes the receive tasklet
> read past the RMB, and recv(MSG_OOB) hands that byte to the application.
>=20
> Bound the producer cursor count to rmb_desc->len when it comes off the
> wire, for SMC-R and SMC-D. Leave the consumer cursor alone: it indexes
> the peer's RMB, which can be larger than ours, so clamping it to our
> RMB would under-credit peer_rmbe_space and could stall sending to that
> peer. Conforming peers are unaffected.
>=20
> This does not bound bytes_to_rcv. A peer that moves prod.wrap forward
> can still grow bytes_to_rcv to many times the RMB length, and recv()
> and splice() then read past the RMB. Those reads are not fixed here.
>=20
> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-04=
cf85a6-v2-1-95ccd669d291@proton.me?part=3D1
