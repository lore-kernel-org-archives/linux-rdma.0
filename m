Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637716;
	b=ZjTC4rnyCvskt4n9zzbeWOxch574nZIRr4sRKUrZ5pq+8whTdnvfbFDM3hzo61Kr2SNM
	 yPqUd/n67XvzgiBa+4YEP3UK25OIso83ShyQSxkjaYiWV1MCWqav6+HYUah0rr0//d03R
	 hhS3U8GMP+2faY5Dk4yB2M7Dm/zW9qFJUwvbHHlSUb8GmXi6APbh74Gv4LtW2nkY7Lgaf
	 ILYUyMjVCgKNC7I9gHVcl+m+/IS1NYQPvynmJDE8BGBGr5IaKibMCB5RTvX2YXJO0TSuR
	 aAFahTeV4ituAgOblVjXtoS9t3tZ+JJ14MQ9C1GF09EjKL2N31zMQOad4InLqyX1vyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cZEXJ7kdWJC87xm+T4GEAWVINPJFXplXJ2Y1jO9HkrQ=;
	b=JD/qjcMvxBM7kcOQwcGfggnm6okQEauQJg5gO4iQKTNJpWAR5mtZgySh6Jdjm6OS05G/
	 74bNaunRB4Z+hbUywDlPO9AV6HxtEw3Ug67yqpANj8h+hkUKQ1tyu+DHIZoLyyKSYRWDy
	 nlqhn9Ic2AEVb1JLCQswnt5Psd0Lg2R3nagWVtrfbrlz182obTPukvI7mCLSs8bAabSOM
	 omkfAOKi+wj3k94LNc7qFkLOcafYCEafB7RQn39Er8HSMrKq+utHYqcyU/RNMO6XbtZQR
	 KoHBN7yes0KUFo4VonloRehmffPJbIowT9cSeiLG49lfxQm9IlyUzuW5YXXEQUxEl6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbBj86+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D7C606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbBj86+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D70B1F000D9;
	Fri, 18 Dec 2026 23:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637716;
	bh=cZEXJ7kdWJC87xm+T4GEAWVINPJFXplXJ2Y1jO9HkrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbBj86+4Dxn/GVXWpVoxhCttKrRrcRoZ0drwr/rletBhE6T9ukIiH1FShocGbVM5Q
	 DxQHX6D5zA0BpZg9+p/LBWL5KjcOSh0AiUQtvvUoT7zHFX0Av2GRd7D6us6AXke66x
	 ntusuA13XRoC1mW3hR1Jvb2awAQJ7h4CY+vjS3hIKes5D53/VbvRDlMmsdmsgUkWVP
	 6QdHZ85CNvqCJhSBknKwvC+d842Gj1r2U0X3Ta+3UPwK2M1TvMZqVcufKwG3vAIqyU
	 L6PDkci7QmZfER2bMKaAMteguuuJ5qxYZFNN18olxr6s8S7vYa44/rRrwELZzJfXqK
	 JCxxptgR+Ivfg==
Message-ID: <sashiko-outbox-278837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 10/12] selftests: tc-testing: add tests for
 the psp action
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-10-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-10-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/tc-testing: all psp.json tests unconditionally
  skipped by dependsOn
- [Low] selftests/tc-testing: test 27ac dependsOn unguarded netns del
  and && split
--

commit 9f63ba23f6fcb987aa4cdea22ce3eeb694a869e8
Author: Todd Freed <toddfreed@meta.com>

selftests: tc-testing: add tests for the psp action

This commit adds 20 tc-testing selftests for the psp action, flower psp_*
match keys, and PSP tunnel device creation, along with the corresponding
kernel config options and module preloads in tdc.sh.

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/actions/psp.json=
 b/tools/testing/selftests/tc-testing/tc-tests/actions/psp.json
> new file mode 100644
> index 0000000000000..e210d6ab62bb5
> --- /dev/null
> +++ b/tools/testing/selftests/tc-testing/tc-tests/actions/psp.json
> @@ -0,0 +1,530 @@
> +[
> +    {
> +        "id": "8357",
> +        "name": "Add psp decap action",
> +        "category": [
> +            "actions",
> +            "psp"
> +        ],
> +        "dependsOn": "$TC actions add action psp help 2>&1 | grep -q dst=
_ip",
> +        "plugins": {
> +            "requires": "nsPlugin"
> +        },

[Severity: Medium]
Does combining dependsOn with nsPlugin cause all 20 tests in psp.json to
be skipped unconditionally?

In tdc.py:run_one_test(), dependsOn runs via exec_cmd() with stage
'execute' before NAMES['NS'] gets its per-test suffix and before
pm.call_pre_case() creates the namespace.

Because the stage is 'execute', nsPlugin.py:SubPlugin.adjust_command()
prepends 'ip netns exec tcut' using the uncreated base namespace 'tcut'.
Every probe then fails to open that namespace, so run_one_test() skips
all 20 tests while tdc.py still exits 0.

Running dependsOn in tdc.py with a stage that nsPlugin.adjust_command()
does not wrap in a netns would let these probes execute as intended.

[ ... ]

> +    {
> +        "id": "27ac",
> +        "name": "Add a second PSP tunnel device in a netns",
> +        "category": [
> +            "actions",
> +            "psp"
> +        ],
> +        "dependsOn": "$IP netns add tdcpspprobe && $IP -n tdcpspprobe li=
nk add psptdc0 type psp; r=3D$?; $IP netns del tdcpspprobe; exit $r",

[Severity: Low]
Can this dependsOn command delete a pre-existing tdcpspprobe namespace
that it did not create?

Because "$IP netns del tdcpspprobe" follows a semicolon outside the &&
chain, it runs even when "$IP netns add tdcpspprobe" fails, such as when
tdcpspprobe already exists from a concurrent or interrupted run.

Also, nsPlugin.py:SubPlugin.adjust_command() inserts "ip netns exec <ns>"
only before the first command, so if dependsOn is wrapped by nsPlugin,
"$IP netns add tdcpspprobe" runs in a private mount namespace and the
following host-side "$IP -n tdcpspprobe" cannot see it.

Using a unique name such as tdcpspprobe-$$ and deleting it only when
netns add succeeds avoids removing an unrelated namespace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D10
