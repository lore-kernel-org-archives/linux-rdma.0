Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435072;
	b=zWl1jnVvERhSXO6Bj9lNhDJBymlgmpusJfQ4kDSW5ROQrCQi/xNdQoaWlUpCpaLU3pN1
	 81eG+esZdtawdr11KHQ2Q5FN/dXzQZeuKEBu/GqP+TbB1rFUMFhg+EdVo4E1IN2rN6+NL
	 wnmvPfs/Pz2anTZwV5m0ShlDEgHdI39q8c8F9bfvUDQV6+Y8nFEMvqVrqReYoqmfYYmGy
	 /6hiSI5o5iQ8fNk9o2HYnqnLHQ7e2j2mvkdFbJ0oQ80qSvO5VGpJmwUhsfgT+icSbkcoK
	 Z7kc+x5mUpE3rsbikql+23+CN1d/oJs58RShjn7LeDScQrgz/1vLLVfvDyP2oxg4iJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aEtWfizs3j60QBDsORxMCWhBpBaTENCLiPaX1g/KYPU=;
	b=FY993cMot7FU92B1bH/zqSXAIaVS7A3yJYv/dJcMBRQWsI69CYTLVlGUOR077TmWS8zj
	 TZLYlvWwzfm6R0+wiiLBXJPZn2OX84vsnNRWYyeJYbh9xnx//HcpvN2Qq7gAjthHc8lmg
	 bAmOPsQhKWAkd5QO9axFiTUdpTbIQZIwvocE2qKLtMbk5wcIjYVcrjmu2OdFSOB3r9f4R
	 5EN7Bzc0QgsK/FdcJQ1BDEFrkGw6JnHQf47aX5kOvNmX4pdaia4rjrc3hJKZRz2Mmnfq8
	 DNNM6XJyI1VaG2wO4/GB5ckyWsgCB6ITgk0qhk3vv+faWQpu1P81ONW/lN1FOb/s12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jspa26mk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E836606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jspa26mk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE091F00936;
	Wed, 16 Dec 2026 15:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435072;
	bh=aEtWfizs3j60QBDsORxMCWhBpBaTENCLiPaX1g/KYPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jspa26mk0QT+6aGssVXzqyJGUYvHp80DEowrBsELuor18QqyGryKzY4uCpL4qenq3
	 v/OY38zNfsSVvqsjbFSVOxPFZiOdpug73efr6iOUyMc8Q8CKF/xiYk58WD3pi0XpYH
	 VBFWRT7RRNyx0Cgb9T4Trr2EXAna+OgznBoAYxMZYlPDDohNyKymPBnJFJUjRR7pZK
	 mO6GBwafr5LCXzptlH2ZQe/8P8gp6g3YLIW2du3Z4rPrwaeylJnjbzyR0crSne6gRE
	 z7yT/s+5sU86f6QI7sOlFJ95HoOTgh922me670l6NwdjulXJFig0P+CvPdcRwI3bQF
	 qjizD2Qn4l9kw==
Message-ID: <sashiko-outbox-273337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net 0/4] net: rtnetlink: Check request credentials in link
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yue Sun" <samsun1006219@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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
Date: Wed, 16 Dec 2026 15:31:11 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216151816.2969=
2-1-samsun1006219@gmail.com
