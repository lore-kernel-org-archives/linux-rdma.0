Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595268;
	b=Cd2THDORi8OmmZYXu2rppCvKY4p56NBbNKxi+F2cC0/8ZSRogYl/mwRCtC+YX7uFIvgV
	 CwTXBam7GXR6IRkR+KesAGXg57A5cLjhwS0Gd5iaJlizwX+prNm+hgMnqvSX2p3L1M60A
	 Wv4yCIYXZLRnG/uG0iCA6T6E24hNkodKwGXLrs8Qyq9tQ+VNY420C6sfxg+zDDibejXTL
	 erkFw3NOd+rgiBx9kawql2JRwFEkxHqL4gmD5POAYD6GkvL55r01KjdjmYYKgRUtJrc8F
	 +Q3J/ifPsYuqNk169H+7Tk3/vhVbVprnFE4855h/tnvgorHx2oitgVJdvEY2cC7/Y0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vZ9WUzHOGEs//gYoU4pixEeT8PSWL1GGP+ERNsZluWk=;
	b=w9y9I8SP/w98yaXQ5DgBIbF2AGW86a5NCzab8P4h8c2l/umAlVQilFQls2+Ep9w8plak
	 i38jtouwHMYlNc0bGWxeHX/CvDaI3FjWo0AzXXwkwrwt9qVriBR36x+AtyMJyjWWIqC9k
	 7JFpZYuToodoISPKQFgYqXmvry+nuxNzpo6nBSYvJn+e1j/uS1TapLXMkytplxEvAbb7j
	 nhZ1NVAxJFcEDFXQCm5p9CS+H6Jt7sYQhp2mTqZaZhigeuU6fgZf4MAd0tRer4H166kuk
	 xv5cciH39js9wWk3l4gzLf+XYcGfTjWdPug3OZ/anxgV4ZkxIs7SRP7WjKC6ZOq1/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsV57Sij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787BD606A336
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 12:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsV57Sij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FB11F000E8;
	Fri, 18 Dec 2026 12:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595268;
	bh=vZ9WUzHOGEs//gYoU4pixEeT8PSWL1GGP+ERNsZluWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TsV57SijUFbEhPcmudheKHAW+zwf1J/wnzmk9v6wu9oQedO7Mhz1wsxNeKP7vS1HE
	 6kj58ItxNrL1K9tc/nsqIJFSKlW7w8aHSokQKM4z+YXudJ33PsYIgHa38X+1P3UMZt
	 7T/XuR1CNU4/qps9UDwLOEDwlmTemMR4FZ/T6or6wpZL1wkaAXVEprg3mIz9UNQBJT
	 kie3lRUAqkpOKkjonaDKPIg31iyYjKzM1LCWiEETT+vA8fG1WwhJw2DjdYRRel+Qba
	 urMtYR30VKoRhgN4qvGJ01wuctRwRpBYqgOr2K14tdsz1UeQB6RYaDaCouWSYW64jG
	 S2HhnBiJtigmg==
Message-ID: <sashiko-outbox-277531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next v1 1/4] RDMA/ionic: Destroy admin CQ before
 freeing its adminq
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
References: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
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
Date: Fri, 18 Dec 2026 12:01:07 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218114900.3835=
251-1-abhijit.gangurde@amd.com
