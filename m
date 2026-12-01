Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098726;
	b=PsNc2B/TQI/c1r6W7Gc9I2uhGU2oqTtGLKvZ3dJoOO97M81szqDpEjSPmjdwN5MDmjEO
	 0Nk5EkCxJkJLmpHzi75K+8Q47+ECdgwDO7OYLBi6kMQZrbNZ5LHbVUcE1kd/FlJOG1N9G
	 FIuIjA6yD1ZvsiP0vITQM0yu4k8TdGvE5H3xi1nbXjAh+e9aPCrEwHD6MUCR1xlWH5VM/
	 W7Ee2RyJolohF1V8mKGTED8iGcQjZZVWn9e/s5H/W6lal2pOG+FecwdDMJkWHUwCn6/JD
	 ChRKZ+iDopgUjveHIsRVtVGNS5s5UdqH2dRSz3CwaQ84DBZlHR5hb9HwSTu0jlWrboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GIgwFoOvdXH8M89nvif9mlXRR40TRwCwj4SpQ2E7imI=;
	b=1QH7CdFd6B3TPPM70cPeH0dhxroHAWifkCBQZyYU1I7pzjFLueQxUUChfEHoyElp395G
	 ++dkx7ufgf2zUJZOAvJ8ht6SQ1Jt3yfofYl8eVjF28gD+XfuA0iQqGAF7uGcfSTjj/Rxq
	 le/Ps9NU5Dm+Bo5kgFSDuHYovZ94skTm8alSEXgswbhXFt6wuGklcnTpNTc2q+djslsxN
	 6TNOHvJ8hZ3uWitFDdrgwt5MWpSLOE0O8o6JQPV0BiK3uZMxEr+8EF7+RKHAIoLJCCtU9
	 QB2VrPW8FTPp+0N3LM9OeHlR1IMw3M8TGtblfOvobEmO1wLV9TvahTPXw5gl9fBbjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL7Z83nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBA5606A31A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 04:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL7Z83nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974571F000C1;
	Tue,  1 Dec 2026 04:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796098725;
	bh=GIgwFoOvdXH8M89nvif9mlXRR40TRwCwj4SpQ2E7imI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UL7Z83nxNW26LO1AVMu+dxFFu3eHiOb6WueOZ+XaJ7Od7vyhwUfGrPcz4RHLqHFkl
	 OAQiFTSA3bVdNkW1w+/SQ2SHA4iFtim6ak9jXy9uJj4qI5waRBwGXiVTOlDXKefqG2
	 ZqHCz3l14bN1gpZAFj9i2cMNTNF5zsEPWhDmMqaLl7u4h7vqucEHeBmOn9g5ILkk/E
	 15FMPax54gZy9OXZWmEvoneQQdcdO9zVY823ETqtmW+GrrgYoowYnbckeKqbGX+Uyq
	 md7N0MbaesXRLwnoCrMOTCMdogqVOY5yyFYT41qQx3AIkyiOIDnkDZBtDZP1gvZnSr
	 U3y/x+1b++GvA==
Message-ID: <sashiko-outbox-242492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v13 0/5] net: mana: concurrent HWC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:18:45 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v13.ab4ca86c3bf=
24a51ad8a84cc8a0220d1.0@linux.microsoft.com
