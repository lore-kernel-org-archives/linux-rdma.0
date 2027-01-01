Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785045;
	b=3jzpQJaoJhzhXCo+63IY1sc+naO5K5c199VSd4IUZcpyAy/aKEdRiL+e90Hfj/IJdk7u
	 1wOv++tfBn0CgmgrJZ8Nz1u6mbhf44m4GPPhjHrOlsMlSS+wuBEkcW7r1w5RTuWlsAiyh
	 LYJy5+gNDye92hAcpKDS/m0C0tdEgVF87+hqCek4+X2hLNDlYPDj/yM5XYX2Bw+TyIMQ7
	 xX2zWyfScNSCB5sA8LdZESvWDlkwMlTaODldFbpqN7N5dDOAG04sE8eqmSPmsIW4qQKPt
	 QyzBP8SD4wufr0Kbtgcc65sRjvMvR5L9T38XOAkDLpESbtFYnhr5L6Ak940ZI6sZFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fQJ/SdLTBWCCeo0oMdmDbszNkQtgif8v24HpBHFKwfA=;
	b=4zaKR/g+84cNNAmEfvDEeF8uosJ8Mn4kSceC+ujjCAUpZg+BUB+Jn+VYR32LJ24ERNUQ
	 acQZMiZAWAwnw/ciwwKe4g7Ir3yBfBOofdCCVx6kw4xOEcDm+utSO6vRZbRMSyL3CsOec
	 PtkkKet1Mp9juPY0DH51h5Vu69UueSvQkZwBW0w6/D/dPVb3WGpTblnsy7RSveoUt1tsw
	 pGNMNv9fEkV8LAYkbZTDyCARmdwYPOk4lESTrq2ejGSqyYH23DTTBvH+4aMSbfXQGXPQI
	 ACKW5V8pPAA1WAcmhrI9Ih+hJ2nK0w7qFVJAUEFNwr74xp4x/oQ9kPng//HzgUp7/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fR9/5lOh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94A8606A31F;
	Fri,  1 Jan 2027 06:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR9/5lOh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA371F000CA;
	Fri,  1 Jan 2027 06:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798785045;
	bh=fQJ/SdLTBWCCeo0oMdmDbszNkQtgif8v24HpBHFKwfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fR9/5lOhA5LV/vcEw00TEFz3johLfQz7J5nxKshpHRNK+/+50DqvAbfeD9Oit2F7S
	 6mPLiNLNhwSH3dMqitKIrr/sEh8zaOqD1OPrqLBLaXwjthfLUpr5Y3iRdf8XUVUgSH
	 zuqFw3jbj8U3RgiHm13No/Y2rbGJjuGDS40lghJoYBWzWyQcyEZahHAFa0qy9u89tW
	 IhgLuoS5dJwR8kP91EGuuVsNwTaEOM5ACx44seTeO7zQ8ayP/SLmvjLMIP8RoYGp+z
	 SmaPfeh9tsxNxcpH7H589u79KR8zAXpBcHLPZZKOLyF4mjygp+D/2T1vm+YPDuycpH
	 AXCJWY+7GUUcg==
Message-ID: <sashiko-outbox-294535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: recheck a connection after the failover's
 wait for a send slot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20270101-b4-disp-c8aa3180-v1-1-1888b6accfc1@proton.me>
References: <20270101-b4-disp-c8aa3180-v1-1-1888b6accfc1@proton.me>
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
Date: Fri, 01 Jan 2027 06:30:44 +0000

> From: Bryam Vargas <hexlabsecurity@proton.me>
>=20
> In a link failover, smc_switch_conns() drops conns_lock and waits up to 10
> seconds for a send slot on the new link, holding only a socket reference.
> The connection can be freed during that wait, or killed just after it. The
> switch can then move a link reference or a connection count that the
> connection no longer owns. That can put the old link twice and leave the
> new link with a hold that nothing drops, or make the new link lose its la=
st
> reference while the switch uses it. The switch can also read a freed send
> buffer descriptor, and post a validation CDC that completes after the
> socket is freed.
>=20
> Set conn->freed and conn->killed under send_lock, and check the connection
> again under conns_lock and send_lock before the move. If it has left the
> link group, move only its link reference. If conn->freed is set too, move
> nothing. If the connection is freed or killed but still in the link group,
> move it without switching its cursors or sending anything.
>=20
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-b4-disp-c8=
aa3180-v1-1-1888b6accfc1@proton.me?part=3D1
