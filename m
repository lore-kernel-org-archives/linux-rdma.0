Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891650;
	b=IB1t4uFRYHiuTS2qxWp0Xy+l8SKvYE3ZaIlI2ye3qzUX1bVPzKsClw+kAacRBi3Cohjs
	 Zqo9ghBGxpksWEidZflgeyOQw53xagNqrl9R5qYxlrvxmwyOhEC0rf5na5tBAEsJBT3qg
	 lK2QFNKqeU2h+mLRPCIFGN57H0Wv+GVtrPOVTvagc4ATX5OK3VIJaSZUbBRtAl1sZExt/
	 8N5DiLIW37PAq1JB6qhU9a8GTeht78pQXguxL9y08UAH8pFzSwAHeLeHxBtT0tvR1OI2q
	 WDQMiwKt6l95XeISn2poO76UjARW9EswLNxlpkC11TGC9wUk4oDTooinIaFfsAKBPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xSlWK1ZeR+5nMQ6OhFcCvkBp1VGEh+zoG9Quwmuu7xQ=;
	b=MaHEU6uXLD/dOhRuSEOI8gG8awWplB9glL+s1woitlELxhBVwnuBT35WwY7A6+zDjO4w
	 fyWsWfQnGLVMPImOOO6Ae7JanzJilseJ3RmjvvEnwV3jky/gD28YyqzXj599L7g9bnrgg
	 YSLPHwKpg0nY+HJRdZe2UMjGncq1PFXhqXQmtEhAPhSJNN/pvFy2OcwDKYYaNnDxYBEyE
	 QOxoSQymiB3STMmGagvdJYp3+frJzH6YiojmRPUZNW8mhJCTz58gPv9xDqaenheqT2gR2
	 Na84g7IATPE9l0k1EIJjFJ3BzoTCbgv/miJIdNr+SebG03RspC38jOqWDEk/DPVtN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlNzId3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88836606A33A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlNzId3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FDE1F000D9;
	Mon, 21 Dec 2026 22:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891650;
	bh=xSlWK1ZeR+5nMQ6OhFcCvkBp1VGEh+zoG9Quwmuu7xQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JlNzId3tSo7YfBULg4yoRNG4N6QAqIU9DwRnL32js57XHzgQTaot+0T2WWCbSFZwK
	 vEP5IokBN8vIfkm9YHrQq7n7/t+IEZHvLZSSSrjDlTGEteq/ZYcA9q1QWgIB/ab0+A
	 iguC419CTQDibtg6SVOTUnuaJv9uwFJ0iVT8j97k5zkbpWxO1X673o/ZIWhKpk3EIK
	 cJR6pzn9euySr8Ivg2Att6DfIxOZanCo36d4A7vDfmRjkLb5lggkm033aLiq5omxCY
	 ulZsImS3SZCX/ezz9+f3mMrtS0dkIXR+Sj4N0fV76GtUSMf4/Q4Recpexml5oq7FsD
	 EJEMsZh8eCn1A==
Message-ID: <sashiko-outbox-283396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success
 without its data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261220234734.16951-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 22:20:49 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("RDMA/rxe: Restart a read response whose first packet..."): 1
  potential issue (1 Low)
- Patch 2 ("RDMA/rxe: Do not report success for a read whose dat..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220234734.1695=
1-1-evanfengff@gmail.com
