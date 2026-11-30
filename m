Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003091;
	b=zXSEoRl+GWSGpwna7s9leYnQJ3BgSPTabTKtVe3RLW4HSTdpl8Zi0+soGpYH5UZZ29fr
	 riL+LZXuGyfDCQoMf7Ef292K+jnPGzdfwv8Q+u6FgJ5+PKnqqGZnqQKl37kWyQkS/kB4v
	 64YNc2716JYH9F3CAn9i9UO0jQ/drjwABWz4DlTbOtVd9PDNuzZlji6vc0nC24H8dQr5O
	 vHfo7tobVcHXRTO92Ga3BocRl9NSSXU+PV0gYy5XapUzlp1kUXAzOvCFKbZWDkIDg+aRW
	 2pg9ZWgNKT6ZwqRkFAmUs4YGVS5Rme2YZYdXT5gU47KMc38sK2XdjaGvk6dmYSGVXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QUORGS9D+q63YkuazICQMxJqu6OLXDGAaSV4UThuG6c=;
	b=JEiDaxo/+DVZOyb0od7SfRpamTtOsxLb15hvDMwYAcAwXKucmMSIPUfIBHFWSPSeUdag
	 M97V+ZcH0G+wiSQdh1VbUsjf0J6YrbkBjEsZ4NQtnbHRsJkrweFSShstWcy+zSLvsQVt0
	 ir0uTR1hHKIrKUtZExDe9E6znlj7zGWL7RJ/kboSdGGDfd+bo7yUSLYvLwM1kHi+aDi/G
	 wmxmKJGgydpRE0BYeo1eELse33caSVJ5+vue9gvmVdKRpLo0/meVbhJ6XqlxETyr8VB55
	 gbZcD1kVoy01KRqclD853nzTyhkXA41I6iMfP+Q/sFoNrqIM+wA4nn5YlvITomp/UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOfiru9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8DD606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOfiru9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DA31F000C1;
	Mon, 30 Nov 2026 01:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003090;
	bh=QUORGS9D+q63YkuazICQMxJqu6OLXDGAaSV4UThuG6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOfiru9VaX4B757CV41FiS+tvtV7TMuqcMh+K7DXR76khUXvS4TRJ8Lodw6i4Q5Ct
	 QDrDa1ax2fAPeCqm7jBDGrADPcgkVhV+A08xW6bLXtz/nhbxI8hSu5CE4doTKSek7Z
	 vtIyZbcMgyrMSTnxCw7Ms2NL5TxJpZRYwo3VbFTrE5uEYudMbl+YicT4o+X8D1OnUN
	 UqtsFNBCr85Uh5GFCL0t5BKyztm7G154+yuYXpj7GQSolmmjMOnhfOBGrr9YepeqW4
	 eiwIAodE7YXVIVTg3GZNvxJADtMZED2VMdM+ifyjS/efJ2H8cOChIN2jkkfc6ud07B
	 GMmSTV8JY+IHw==
Message-ID: <sashiko-outbox-240221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 0/8] RDMA/irdma: Fix validation of user and
 iWARP input
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130013307.2848330-1-jmoroni@google.com>
References: <20261130013307.2848330-1-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:44:49 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130013307.2848=
330-1-jmoroni@google.com
