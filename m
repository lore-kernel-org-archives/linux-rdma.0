Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150561;
	b=Bh6lHa3HcUHFNSBNJJrJxTbJ7zE4b+y+t0TIduDsJ5bRrFSBOBVxiEYQzlfJBNsORmBj
	 EZNLHTo4hcEspRIbOFetPVhylyMCwxb9uciEzMmquTw/wxDnbOrjqR8n4MW1tyQBmkiJT
	 NZgmK2Nehbzseo0Bsn0ddv443bP8Vzmgbrh6U7rgayDVNsxw7lN+03MscZuShg/zm/pzy
	 9trqyEh5HdR2fQbLtzn7AvP70xJOFc9Im/fS3/hB7wINhYpJ4LhwhfEpUtXrI+Am+UohH
	 P/L+kvOKaD3mhggmHyOdfiErkh9DCBOVGCy3wFqnDKMhkD8ISQS0mVBQ0se22yXp8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qWjjKxygR1OWTbkwxjnKx9xd7zQbvwgpjS59nB5AN1E=;
	b=tVcnA0LyBGKxvYy/ku4hxwl7/exRUixbNQVuDMB66kLvk4uw1VFDLWH77zlYd3Devucx
	 EaAfxJVQFWX0uYMFV34C3kkI0gLlgvP3JDkBPbbXNqwMw4ph36AblYlQSa1yQHqchE/WJ
	 OC26/2KCekS90urOITfU2W02fkr8HnNffumvkleSvFUDXoArQGwWLrvSYrJH9RIDPKyPz
	 7RyuPxRoFpowDZ5ulIYwP3XQ/XD1r4yL2SEKFRep7wTOIomLCVtLrAUvpAcAx9INyRnya
	 YC5LEwB+Cj5b+npGNYhT2c71cvHByGrXasXtPZ1k96xYOwgqcXVhk1FPN2XTMCEsvjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEIRkyu4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABF0606A31A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 18:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEIRkyu4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05331F00897;
	Tue,  1 Dec 2026 18:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150560;
	bh=qWjjKxygR1OWTbkwxjnKx9xd7zQbvwgpjS59nB5AN1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PEIRkyu4Gormn0guXmM+84WyLb/p7BGuNeFIsl/hsxfzipXeuunk8xKu1fHl+LJA5
	 R+3yVE/E4WnCfuXPN/6+wIKbhq1bldgEWTOwdSOHSLVh6N7VZqhc4yaqzWx7yKfUtQ
	 fTA1guXss3tA+tPGhRpjBVaCsPRyhJSfC3ocvF+7J9o0F8Gd0LttQG2J6wLxMaqNOD
	 9My43fPb0F7kG5UWppVtD7j5OyFycx+DTV5tIMFxhhnQHbHy4G464SdYbW/0uUam4/
	 oWUfwmGsvKnNuJ0Rzsa2WIQcJVC61XdFC9JMMo2ko7pxv9uTepaP64APdqv5Nc7YOB
	 dCsEW/qFs/WrQ==
Message-ID: <sashiko-outbox-243993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2 0/5] RDMA: Document maintainer workflow and
 bug-fix policies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
References: <20261201-b4-rdma-maintainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:42:40 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-rdma-ma=
intainer-profile-split-v2-0-4a2e9b5ee349@nvidia.com
