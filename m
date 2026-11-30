Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079058;
	b=Vzos2JEX1fD4Zr1eYPwXAmNiAak3TzAYsO4P7ohNprEzESXoy6AwCdFs9J1HBly8mElu
	 KqhhQC1uANwUZ/ZFr0ipl5ue6ftE58cdyrdc+9KuNr6JFg520bk0owQaUFXvpbPsiKe6v
	 lUNLBtO9KIflX4czAGyhLi1wtq91O8MEJcI8PpTfajv7rqijURKYh0QpvTc2+aeLY89/J
	 88gH7Jzro9AsKjLQnju/dXxPw6r9BzXHOICxR+qPKHjrOkdn5zZ4ddISeFcx9LF/UYjFf
	 faK1lCgYmP/QG91FPYLLn6sGBK3KCgFSNhNFEDAG1GQ49dURA0FUyjqMuqCbQra7jcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pnBPv3SptuuBCTmJ6VS3kIX6V377XNI2HBc21PgNYac=;
	b=oi/T2U+KtawwfaGSdrvsDJZ5X6T8nnVvLSVvaCAgpaZ1iGuoQ0+3bYeaZNUkR72Jqpiv
	 k7gE7nVEIrUxpOg0QApFbpk/48YFTQf+EkEyHIVLNQxhDsuGoa1RD8Rk5MTIyRbYKK8nD
	 kJUfT18u6yyPwZj/rrT8YaTz/HyyaIjC0RYOIVDO6BIY4FCUJdKQuevKfomOgtQaltBjm
	 gUfi7GmUFoqwY46JmADE62XbX2an67Q+OYdDDJOPFZaqNYpUjgLC3X4OQuWhoavBe27Vx
	 E9Dj3AofH9ZTcXTG3z/f34UslROnhjBv/rkEhAMzemB4bszAF9kleqvuJ0CfinZCLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl8dmGXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37EE606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 22:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl8dmGXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E6D1F00897;
	Mon, 30 Nov 2026 22:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079058;
	bh=pnBPv3SptuuBCTmJ6VS3kIX6V377XNI2HBc21PgNYac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vl8dmGXaLOK6SKYVxzo5xxPDPwtDpd4tr+scSP5Gl2eWJ26oGSgaNu+6kttNcevLL
	 iaLsEWRrKEc/TmTZ3HJM5WuwBTOfetOG0DADpZC/8CRKcLSjpCnqOcqmGDOzvi6Jp5
	 T4zhqA4vl1DeiezUOEhNvpuW0cDIsVl7mEhfug4hVHBUStdBKeag8kUwZxdAP0fx45
	 QN6Vsjjz8N9RboIBF+StPIPRrr1/m6xkPxh+vxZ6YAaOxccHZDpgo9pW5fpFdbklmT
	 CDYwLHbj5f7a2vcUHYX76laMOdy6wKtdCyWvGBjLhnq4m6sEyBObilZKzBf5avA9IZ
	 kO8kds6Atal7w==
Message-ID: <sashiko-outbox-242146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/20] smb: smbdirect: urgent fixes for teardown
 races, sends and MR invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:50:57 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 20-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796077472.gi=
t.metze@samba.org
