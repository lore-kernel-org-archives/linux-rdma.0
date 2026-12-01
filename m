Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123231;
	b=rIyQOqSTQ5/S8hae0rtoeJXhYW3BMjEvzEzmyYTX9rzt9s+trOFj8wtkYuvxm/W7b02C
	 h2Hq9eTO6l00hln/ozIM2L2iiSbmsYhir/dhIXrvDefxSfwx6vBfsU5DXGyNl2GIxM//Q
	 jTQ3vWAi80AyfErYRtTVg/Salvn2v7p79f1UdAMr8vZNE5hJgzC4EPYVc5CFBcawMd3ES
	 WBB9Deaf/aT1KF7ewexxw4BKOyUi8DKcxvInnH1LAg+pwx7BHvuZMJfn1XkiwS4JGW7wA
	 tN2pQbw4HaQgbUcx3VqPQpttCA9C2IcItX9oPvm2fxF8hvKFi8BRoygAKb38aBhyhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123231;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=iUZdVFhkbL+Vy8mc0aOg2u4SM7p1ebw7XnVU7pBOUoo=;
	b=mwvgD1HIwu7AIpdKJ18aEQ9OuQ2lhO60na0LLKs0wXzHgkKuI/8fED1NYftccUqfASLm
	 bf9TlvXt+Morqq3zoA9JXMO3KaigkQE50UhGlvRjOyxu+HDfypAdzsk+vORk5qHqYDUQa
	 xuStD9NRYRrDSfqD86jIiQZXozq1nCr345JdE2qaIBiJ2zCOGqYPFhNuI4uzL1sVTDjke
	 Q5+A7NlfNw4WrfaqSMvxGEmWqJNbbqQWe8mxy0wjEj6DY4r9vs5QY+UydyAtl6mwYlZh+
	 sJOmDD33pDC56ieO2GoLVjyhey4YB7SJqqSY9NuuFY6E7AaE9FFEIHOxdw9fbZAlkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTSyvP4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98178606A330
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 11:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTSyvP4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3253E1F00929
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 11:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123231;
	bh=iUZdVFhkbL+Vy8mc0aOg2u4SM7p1ebw7XnVU7pBOUoo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CTSyvP4kcjXspSmUmGs3ddUPDrZPnXpbCUOUBYuCGKIbmOJyuxHSaEZsDA7HgnRSm
	 FHd5PHjmL416xR1AlG45NpzJ13ANS54FSxxJgnV2lzqtaDMOj7TmfZ2FF/slfmUDUp
	 uJCISTK+IkRk4n9xY/3Z9NIAMrUxiSp/VwjnMt7dVVy9r1NvAW2TTOtwN/Nt11ICzs
	 uEILY7RoOL7s/X2SQnB/4vKZf+0s7lEW2kzkPaEgiRZB8PFDzVvples2LYuTtoRwAf
	 I5HTClDnLxc3wsPgmjtPQjc7u8ZVNX95M9BtUZAcpa3GNXKBhRoksye6bArGae9+CX
	 84jIDjyXvwQ/w==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c511c0e2826so1353858666b.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 03:07:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGge68AcyV4/sVBVV62z8ukpi9Y1dGI6Qr5rxG8mpCWLUDJCHyHlNcePwfDigzFmyk33YAi/oD6XqgN@vger.kernel.org
X-Gm-Message-State: APuU4Z/vRqullQyxXdf1n7ybkqAhw3Pm0kVsk0tfQdCBhUYFYyTs3Haz
	QXR8Kvglt4LZcFDzNJwlzO/jU1kXbjNscDnkKTafqU0xuvuXUXpC44qw+/zk4LqcxXs4BV5UCpG
	NRLDj0DKAKIrZ0G7ZyDBVDDWVddYJNpM=
X-Received: by 2002:a17:907:94cd:b0:c51:ef:f0cf with SMTP id
 a640c23a62f3a-c513a88a6ccmr2750671266b.16.1796123229764; Tue, 01 Dec 2026
 03:07:09 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796077472.git.metze@samba.org>
In-Reply-To: <cover.1796077472.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 20:06:57 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9MnUMiUrYdv=jFopV2C8Z8W90ME5pV_U-hfkRAkv2cKQ@mail.gmail.com>
X-Gm-Features: Aa3M54omHn5oyQNhDJ2xzPZrAoQH5RNc0ZIqL-RTy5twqpYjoYFajM9_TnibGKo
Message-ID: <CAKYAXd9MnUMiUrYdv=jFopV2C8Z8W90ME5pV_U-hfkRAkv2cKQ@mail.gmail.com>
Subject: Re: [PATCH v5 00/20] smb: smbdirect: urgent fixes for teardown races,
 sends and MR invalidation
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, David Howells <dhowells@redhat.com>, 
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jacob Moroni <jmoroni@google.com>, 
	linux-cifs@vger.kernel.org, linux-rdma@vger.kernel.org, 
	samba-technical@lists.samba.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Stefan Metzmacher (20):
>   smb: smbdirect: don't register MRs on a torn-down connection
>   smb: smbdirect: don't post sends on a torn-down connection
>   smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
>   smb: smbdirect: give back the send credit if waiting for a recv credit
>     fails
>   smb: smbdirect: don't post a partial PDU after a send error
>   smb: smbdirect: introduce smbdirect_connection_invalidate_rkey() and
>     its logic
>   smb: smbdirect: use separate cqes for MR registration and invalidation
>   smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from
>     the teardown
>   smb: smbdirect: don't warn about a status changed by a concurrent
>     teardown
>   smb: smbdirect: don't expose DMA addresses as iova of our MRs
>   smb: smbdirect: don't let MR work requests miss the QP drain
>   smb: smbdirect: wake up the credit waiters after a failed send
>   smb: smbdirect: give back granted receive credits if a send fails
>   smb: smbdirect: don't let the connection setup overwrite a teardown
>     status
>   smb: smbdirect: use the socket argument in
>     __SMBDIRECT_CHECK_STATUS_WARN()
>   smb: smbdirect: don't accept new connections on a listener being torn
>     down
>   smb: smbdirect: don't deregister an MR before its registration
>     completed
>   smb: smbdirect: set the listen backlog before calling rdma_listen()
>   smb: smbdirect: don't let concurrent teardowns move the status
>     backwards
>   smb: smbdirect: don't warn if a teardown races with the connection
>     setup
Applied them to #ksmbd-for-next.
Thanks!
