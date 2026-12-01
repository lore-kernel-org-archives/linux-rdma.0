Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142936;
	b=E7IWnnhfoqXJB5RoppOftEwXgc/JaGqAw7LU6JE52T8DznXPeZApns6NcjLHvJvuTq2t
	 vFZ7r1wfNdWOIOLMM+jgjGyBPFdQ5VqVmu0zC7eMW+h8AKBMEYGj7deecqrwlF+uUR69g
	 wXEk7RhTPAfqz/3RKWFtTv6fthjGx347VJJoYBZsZtbAK+3L5TC2myOcHXiNNZUwt1XpH
	 j7rFLT0RC7dirtYxoBAiiA/WV7R5FXIQ0yfPvjegOr1NYMQDgiwtrcQhiM44uUKfsqXe1
	 5BITBI3301p2iuP+am0yQaKxr+9iWMwUSDduo2cPKIN/Sc3aaAeckClDlcSTih1fo3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g0cjbfEjjzQaX7kHrVlphC8r+HlAYa3T7/MmKoDbC6w=;
	b=YvjUEDBzYfF7za4LyN3U8i3wdD5V2mfKVV/faKjJAn3nXGBCkK3GQsM8UhrxqkIOZnna
	 EqB/SbkqAH0YtRiMzZFlLE8omUrwphvGhWAxWV4nHQ3gdoAOa2zhrYDTuu4BdMvjUC5/j
	 aj/Bvlppa6imkn2yugjADkfx78TBOeYnWjNS26l+KXU9TN4EhBpiYcoUM5Pda32MVq2fg
	 znyAPGk2Jpt78XxsX98TUD4pSxvDXeYy4knHBwt/laJX2G0O786TT6hCDFRVbz4xM8Nbr
	 VCrcBl3SYcfttv57LVlccsukI8LE2gg+e0P4yNcrRrt8XU5blntvvoMZLF7lNtRtdNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgQTWJV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D7B606A32D
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgQTWJV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465871F000C1;
	Tue,  1 Dec 2026 16:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142936;
	bh=g0cjbfEjjzQaX7kHrVlphC8r+HlAYa3T7/MmKoDbC6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XgQTWJV9Fwjk6z9QPoNxEznwWaO2ijAWABP2lyWKePm5wgldmxraEiyVCjXSx+v0x
	 XHnwmSKXtsWbxo5HUtzYnV0LNHnxChoYPle0997F2WALqmxClC3fQDVLuKGr3+dP24
	 WGapTqMiB3JA5GxBF/mXE2GV0FRDxCYFoJeZQbZR63emxUzOgjvnnVyF8KOnKpHBvn
	 l0EtfEkgyoRmzAYfYU9teqmh+z/Ftus6r6xgu2EvIT/bsttUVltvYH59z5eAF6C1dU
	 fUifdSjEWuZ8+F95BegtyFModx6sOvVtc1/4GOTgclBzBFuS+v54YA5+fxVYYyjZaZ
	 opdZB093CPt2A==
Message-ID: <sashiko-outbox-243715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] smb: smbdirect: don't use the iWarp port mapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1796142211.git.metze@samba.org>
References: <cover.1796142211.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:35:35 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("RDMA/cma: introduce rdma_set_iwpm()"): 1 potential issue (1
  Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796142211.gi=
t.metze@samba.org
