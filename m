Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773918;
	b=j3Ckg24sbAqvEj7gSRMAQFyjrw80Jr68eXeYtQBGkWc7kh+hxaMm2ws8UnSHHv2udTLg
	 B98NX1fzOXIMGce8Ajtqz5aF27AIDSFeMGxs/JeP8vpti4oZq3l2puo0cSjnsCkCbUgi4
	 tinpLfEmi7xuYHX9181ERGJQclQDY7H0IOv/bCxN3Fk3VkvEi5hQhVTOIPDUPalo+DZKo
	 1ytaN89OCMXd9ilqFyC+438SOQsmc4o5LqaqGFBowjQEN/325ASbLRC0qn0m8jWAFMAlJ
	 3g46ilE4VxeUFN4jIQ2slfnBBK29u/x/eb+t4CybuId6JoxQi0hxf2+CKz+x2oNSgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JtT9DkSSxfvbPLGeD7kxPrV2/iRerPmrvqTKMUvW7iY=;
	b=HpWb014oFxAb1l+tlC9DvGco3YE/r4jmSJvunxkEQEyUKQVOV097FMYapqZcSM7xePZS
	 1fo9Co7B503uhOF+L2h2WozrqYP6w0fzcy9Yl1vF/wuJOUjczVMgy1Uywo/PoX1RgxjgZ
	 bhhuhAi3OpKiBIxJaXcYr7ScRtV/GfmkAG6O2nYLyDVko0Cq03IPHdzUz8HLdwuA37I0E
	 1bMiOO+TxingSMJ7ETtKn5eN5VzBeA4vmI5K6I5WrwNSOkYWj+gca9ekxG7EormZocO5N
	 isyDV8pZROaegiPMFHOHaPcgM7z1FJPVJyhMR0/g7XMPrQo7iuZT4eqWG6hRj6wqI4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3JxxLN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0444A606A33D;
	Sun, 20 Dec 2026 13:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3JxxLN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440D81F008B5;
	Sun, 20 Dec 2026 13:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773917;
	bh=JtT9DkSSxfvbPLGeD7kxPrV2/iRerPmrvqTKMUvW7iY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F3JxxLN0C2LWvHuLdwFgwp/r98hAAajCM9tIAEPMUuV1i7xuzT6GVX0oVEGpNbMzJ
	 Ib4J4DAj7MOSk41UJVlTa1o+KuKzrt3cpNr0Om8QRBAQNx+xJjPnVI00HLOYtXR/1Q
	 MhK7id6A3RFsPNrp+w0JyzQqqrHs8OvO55UjihFWPH3jM/TYMONFr0bqUSaTftruam
	 vvUVQ+0KWHHHm50eBzha87xBaGexiwDWWnW8wD/+qZavSeYAZ4wkOMJ8hBdBfI8uvc
	 7knRTP8o7lq3pSKCRn13JdJt0PPsbyqJ5QIdJSY5Gwz2Y1Z7BEafT41mJcstSYGxBJ
	 fqzDxfYZIVhow==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/bnxt_re: Don't sleep in the UD QP stall workaround
Date: Sun, 20 Dec 2026 08:38:36 -0500
Message-ID: <20261220133836.1776924-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279427@kernel.org>
References: <20261219114343.1551469-1-sashal@kernel.org> <sashiko-outbox-279427@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 11:59:51AM +0000, sashiko-bot@kernel.org wrote:
> Normally bnxt_qplib_mark_qp_error() leaves cur_qp_state at RTS so callers
> such as ib_mad_error_handler() can recover from SQE back to RTS via
> ib_modify_qp().  Once cur_qp_state is overwritten with ERR,
> ib_modify_qp_is_ok() rejects that recovery transition with -EINVAL.

There's no recovery to lose on bnxt_re. The send error that makes MAD try
that modify comes from bnxt_qplib_cq_process_req(), which puts the QP on
the CQ flush list right after bnxt_qplib_mark_qp_error(). Only a reset or
a destroy takes it off again. Until then every send completes with a
flush error, whatever the modify to RTS returns.

> If qp->state flips to ERR before bnxt_qplib_modify_qp() builds the command,
> it also sends an unsolicited ERR transition to firmware instead of
> skipping.  If it flips before bnxt_re_modify_shadow_qp(), gsi_sqp is
> transitioned to ERR without being added to a CQ flush list.

The race is real but not new. bnxt_qplib_modify_qp() builds the command
from the live state and copies it into cur_qp_state after the firmware
call, and the shadow QP modify copies QP1's live state. So the old
synchronous refresh had all three, and so does every state change of QP1.

-- 
Thanks,
Sasha
