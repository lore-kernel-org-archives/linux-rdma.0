Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888404;
	b=a02MNHGn7C4Y1cUc1Ybdm2r0ksBe2msVtdVe/cUIqPz8PmSlwWPQucmIW4Zdj0IQG0MV
	 jcyCYRIo33VCF3cCO6l+SZiGISfUx0MMdzeqQQ73u+omm/DCCRDtjyf8lSnWE9z4PyiXw
	 X9BHRRfXlJBxm19tiUJIiCgOv+/fLKewaAFMiIO+Q9q1MJnUpKtyuwDvspQnvDSZENPU6
	 N7dx10ZJktqvKBYFQmtXS9IlY3xktyPaPNRtgeEUzz+lrfh4lHKK2ZUr4iNu1L92BatK3
	 vgTafSWn0QTtqlAB1EVLYXTIwUTsfNJ0FYnpz1z4TIWZJeUOECdr7KmJQuD5rBHjp2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KZ7/ythJ88yaZlcoknHw8zUoMk0bovgRhm1kMl8IjQo=;
	b=O5YXHzFlQucmP1J514HzYD6SHuHun/FXKmanqWgtwSwuP2YEYK7pcMGEhaO39nw5Mazg
	 w9xtPRmbSbkTTDrOCeL5CAE6SzSh4eJygGXGjl0nFbQQoVz0Mb+N4ff4qCuLL5E6wBte+
	 8zG5NVmyYmdqQDgTfmWkn7z8e1NIsVxyZM/zDpgAWhBbZDlnY2mOH+w0q3cXJmQkHp1YN
	 cj1s4HqKnnQAWZGjHE8fsDKJOY1J/ve/tn6XkGscp2tVQ174+VFYLGBmVrNaxEi4rentq
	 TiBvsz6nxe8xm61DskAwDP1jDz7TsZF8X/iFGWGq6A2FFzBzHMVvRg9gPE4avhTnuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz8Pkt2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C21606A327
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz8Pkt2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EAE01F00A06;
	Thu, 10 Dec 2026 07:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888404;
	bh=KZ7/ythJ88yaZlcoknHw8zUoMk0bovgRhm1kMl8IjQo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rz8Pkt2WZsFltYtYkQDIi7C2S3bgxizHzi35rd+dLjGXKOUzvgf+OEBqZ6UI+AKhZ
	 KB809Pkj+VlwP0JdZPqILAofWSZJiFekO2xLq92buaLfbz0GKNIzyLWRzgoKH80GOu
	 fY12aLihy4myiwEu5PfsjhycS/NtHEdp2VwZYHx8Wx4qxZj8wfDHElyf53qBqL3HBZ
	 oVzx85IYkgveQr3+HHRO+Jq+M3PKBgUz6d4QmbjKShh5oViRnSx9ldALO8+vvDY1Dj
	 T5/MN4JyAdMCWLnffbYV3PdfUtPN25B3s0QXDdJVO/1XIX4fu7UriE48Fzq/4XGRB7
	 5Qwx8eh4jOeIw==
Message-ID: <sashiko-outbox-260424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] RDMA/rtrs-srv: bound what a client can make the
 server read and send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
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
Date: Thu, 10 Dec 2026 07:40:03 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("RDMA/rtrs-srv: check that an I/O request header fits..."): 2
  potential issues (1 High, 1 Medium)
- Patch 3 ("RDMA/rtrs-srv: do not send more than the read data t..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ADQwIcKbGOIdusHYunh=
WcRwvX5hHsbq2Nj8H@talkjune.com
