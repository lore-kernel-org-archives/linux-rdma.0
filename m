Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932095;
	b=sidSUSF/TEibaC2h9thEJrHvnPJlC1e9NsHdwuMVnEL5QQvPWqT6IxsUHRXfsvJc+ypK
	 fdHtaH80BxdnBLNGzvxa2O8voZeJF/kAbJD/ZHjAuWrPfPP3vZuh1YNKeuJ3VO6aeiZnZ
	 ULiYPPnN5D0j9sQo2qsH5FjAP85MFhy8t2SRaRwacHsTQSVlucWAAsk3w1k2ab0gKAAvg
	 zJPM9bZxMnLwDODd0mRLSs9siExNrCcC4bee2/Cvk1/65zIDWrhnwgTchV4ijKnVdOhRH
	 pmCgGU7Ni4GNtFgepsZxjRvRteXZq2XeHfKSU87TD4JYBZ/tY9DYOwIjbBBWDpeGM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932095;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=29yRifzoFso+Qrbf8YBPluuMf1IJ0erqfhHayldi3J4=;
	b=uyPx9jJK++AHYh91l/b0AmyPwyJJGeCk1OfZiGG4mQUjoEc50eKcR7UF0mED6+xQJTz+
	 DdLSaB3pheaj3s8Af7NJz9TpQy1Av3UTuVdbLCuyRbKfiqm2UIKR/jWyHTBDz4EjL5cb5
	 cyvsLOsKVAVzJ+sR++B880pY9JQfO7jOkXkvtpoONgdfMvGupbVMpwGFHhLsTUMvbL4q6
	 stWJBartRNAXjFcProc88uGreATiSaMYWiL9JhsYRMmX52YcLGocA9c3xH7x9jDkTnss1
	 vVeolS4/DQtJepTNeuP1y/xVhaq6lzqO2/+Qnh628/Y4DDaI+7aLZhiLYmu/C86mW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLnVAKsQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5FF606A685
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 19:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLnVAKsQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D202B1F0092B;
	Thu, 10 Dec 2026 19:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932094;
	bh=29yRifzoFso+Qrbf8YBPluuMf1IJ0erqfhHayldi3J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YLnVAKsQvxRvgdQuBwiP70I/wgfF0N57MeW9cbaJUTsh288VafDHVtQ64RwmnMv9u
	 Dlx5wZVLofveoGTQnSplmPAiTRCh0BZyhaKqLRDM5jbcTeppVT8dIZSb+sNuXajAsq
	 m/ivEf1tjVo3+ntuvB4ocLdghPbwpGYf1nCJYryvwydZqs3VjMdow8TfzRzVq69iYX
	 /qWEjnX32EQwzQYJu9bcEgMmWymHUP5DhKBz7GxndeEUX6czNahoGCf9uT43AH1S/v
	 Ql6kf94VATpnGHX92QpaiB9v6ycTtowWDF+U29sIr7eIjfx+pTaQpdEAxFV+r3sxUc
	 AuyRFYjT8Cd+w==
Message-ID: <sashiko-outbox-261958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
References: <20261210192746.3190572-1-bjorn@kernel.org>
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
Date: Thu, 10 Dec 2026 19:48:14 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192746.3190=
572-1-bjorn@kernel.org
