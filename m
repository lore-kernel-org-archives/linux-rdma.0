Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796304530;
	b=kg7kLKgCQ7SKH9OoWbJT6ue+HaV4e+RBa8Jrl43FQmt4cGkY57qqQTHpkmKHLv03op/P
	 eWCOPqprZEQ7XtFzgKcc5QGsIcGEGi9wLQhTRM/c/3euXtlgxpAXQNFZ78a7JAG/KgYrv
	 4inMNWOykoQE6wgIudKxk+5jOF99evyGBvFiSmhFwMc0QL88VtZgyMkQkkAFG6WLD/ldK
	 qNTTGRqlEBaNPi/t0BMAyOCmYhOh9b2OhPVmRllG7aA4Kx2hcGkJnZmWdLvYDXIJ2U/9+
	 t0CRMDGcM+h0KM3KUbCTcpKIJIPsM/cn57gLDmp4c85qUFVjGE3/z46fhf1y+1ZXGeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304530;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IiaMaa92da+yXt5Z7sAJVWegrvDRUIlWiJPnEsixcKA=;
	b=JRHIj3VOcMJmvS1YSMqF+gNQi54FwnCXqvVwrxrHjPbtWgupifQHXe7a2lD9ncC3qmQQ
	 uf/spq3uEQf5Re67cU7l212+nanu26zfHHLi1vH1TzqJxuWbUeFY85ciu6UZuZX4W4LhE
	 +mMc2SoJZDfGEJlRlGj7ddLRHC5KtzEZzeL8XCO7BA3UTC/PUWwzyDlGf6I9XTg+k6QZK
	 WFleVV5lI5redEaQV8/egMucpacbql8NC6dlKNN9GcqlxFNlFSCi3dS1PtM+4LTpFrLrv
	 2RLIG0I76IHouL0m6Pu74/JDJT5IwCRAnopy3QPQx1SKtTrt5EbFtLTFv1RKTm4NA8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qw6Jh82i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.61
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012061.outbound.protection.outlook.com [52.101.43.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DBE606A322;
	Thu,  3 Dec 2026 13:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DBE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qw6Jh82i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWwLq/3dAcavo037WIG3WhHIwCFV127o9y89HJ7BHGmUdDJVgNaKg095iNqzucavXYBhnVH+nO5P4bMHiH2xBhsO/GW+FZNfwkdaVlyEWKMqrcaGbUC9fVUfmIGHgVM+USAF1SnthEJZPmEFzReGWt3T9UXkhT4CD8gMH/pz5yc6OIHzGX0RhdGvTPJVXpxGUQRK++rwQ+/xLKqnBsC9HWaAOzngLFolLHdNn45m6djyr3tU7Ral6QS9M5fbJr0T5N2Oiqia9oCgZQwd++cAbvTksez4ZtzWN9nFdmVI8cTGzrFgabVbFlURUTHEHDaXEJC2Po8uxBAqUYfQNxn7Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IiaMaa92da+yXt5Z7sAJVWegrvDRUIlWiJPnEsixcKA=;
 b=MB6cvLcdUjYnVXco1nXdYJiHZFdYQRs0ASy2tpem1odkEpyVtY77fL6oPyA4Nck6YfXSTA8wxe86OJgR7gGOx0LB4auafnoOLoYoJAmf2TywgopSSd7g969+eedqlNLsTGFMT5dpwMMoyvpfApFXk/1I0Js2oFyKjfjJqcjeOql1XlU2/g2Q39UNNy1XHRptXnFHBehceQbZqHWeldiFcRwrKbjhWE9bkeFRlTpe5v+jbMEO0PSrLyGhs8PQKnbIAuWueOpNpcdGkBrSxNtP6NUV3MY1UkKizo3AnpdETuqbajh72m3yu+KyPzwznivYiQZxKc3Y1HnR7io6Zh4YBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IiaMaa92da+yXt5Z7sAJVWegrvDRUIlWiJPnEsixcKA=;
 b=qw6Jh82iETRVRjnv3oIamGbzw8D7HYlHgtu5uz487oZQZqW5toV0ayLZLhpYajDnwQ4AGoE+5FO8nN24+LpbD1g1rzsm1uMxIQZDbqFOAgjhY0NC1cf359vVmcewTeXWzjDncxtPzeXP2o6EbAdbWceHR7D2KxQPbuIZn/A+LrW9uNHmFGuGFZj7PfWzz2x4Y1bRBkndD8N3+gO8ofPI63C7jb+9DI+q/CrU/KEHcfg3WX7/BHuNX3IDOfz6AcMv4OekxkC7VDlTlf11fTi4qRmhWFdErc9o+XYv3+/rmmAxqdMSKwtaPI9nk36hxnabu/FxKfUjjO/8GGdZ72Y/XQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by SJ2PR12MB9243.namprd12.prod.outlook.com
 (2603:10b6:a03:578::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 13:28:38 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:28:37 +0000
Date: Thu, 3 Dec 2026 15:28:33 +0200
From: Dragos Tatulea <dtatulea@nvidia.com>
To: netdev-bot+sinfo@kernel.org, Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>, 
	Parav Pandit <parav@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Shahar Shitrit <shshitrit@nvidia.com>, Shay Drory <shayd@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Fix divide by zero when a function has no
 completion EQs
Message-ID: <axFuKTAC3c7gP6T7@dtatulea-c5.nvidia.com>
References: <20261202130435.3442321-1-tariqt@nvidia.com>
 <179621690676.3305.1852714431801806486@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179621690676.3305.1852714431801806486@kernel.org>
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|SJ2PR12MB9243:EE_
X-MS-Office365-Filtering-Correlation-Id: b6bd04f6-e502-4587-7f80-08df51415686
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|10067099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	t5RMLTa8kCqSoZbdyAKgqt84d0YSHxMDm3DKGQxnuFepLm9grKiTRnCkXCjiA2VNbAPJnum1Ap1whPGNBfV/tsq9EokfKLv1BTin7pPXIyUr4qNc24ALiDcGwjc9iqsAD9GeA8lTtVrGfB/MiZVnWq+zPiSxpllSFYwOTBQSCUzZhMF1WSTgG1loXMFyaJTw5iU/WtSN2aA6K1PALSO3RC6DujWUxRlKPl5Ifp7qAeABm5cmUHzWSOM/3e1+0EhGMjcrTA4RSCmb76nRq1f2SDaVAOHdvxwY0KGYO/xCvgVeXw7MBEzXat3u0c9oSQRFbPbeFA8dlOgmj/nko4V/aYxk74L3G2n617bRnHR4WuHcr0Pn3ufcnx5WuNR9Ch6cXC5yGPcAiNaRnOqNEDHajbrnaaLYSnA8o+d+Bjs2DbFstMMlH5gjgVk+u36IWEJOTHlmtHG3k4+ug/zg53ctpJWq3ijIw6O7GMx+HRpKhh8XEf9idB0szHzc6wnLiFnYuVMf9EWOqLDKQpTpbMrryh1qBSJ92yes5Q5SzlzP4/UK5A3cPVxxQtYkVK52Ufy+1Pqfbcx8P2xKWB4LPtTJgk5CP49WzKjAmTIEnurm6FHEnq9BjWpppg3aUhJiY6Ab+OOBcin11KH2ViO/jfcObhrKSC8bN1PTPW6adutPLxo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(10067099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+FGkuoV2tBz1PbU0YivbxD1lr+l9M0sZ6eKxXfD4g66EOcd8wsHaXlp5eviI?=
 =?us-ascii?Q?xhGaClu0FwS2VTfZFZqqKFwcf8xP0vlu1lDVMPpOBU+RpQwfrHlxLJpJd48U?=
 =?us-ascii?Q?ZfKsoraLpj9Q/nXM09+y8UUAPx6UHohbLKgEPHp8g3HFNIXNTM5wu8s17lHU?=
 =?us-ascii?Q?cXIgs1GX+06n4zfGCdpC1NZBK72sQwmfzMv+94t28cduT2fkDUuOjZMzBKGD?=
 =?us-ascii?Q?PkTD5kjMxJ9zIbuPoOC59zQZZCtQ8DrE8NkwIrg8JVA0UAC4aQtFHr0uFI/D?=
 =?us-ascii?Q?9aM0dKYbud4GNr37Ks9Z8W8J3YqSNBmpCzwWRs1ZSIuvmsYtA7UKXJwnWYxm?=
 =?us-ascii?Q?V7UYL1dEVQJzzrJ9XwAUgsXTm1IoaOL+DP7oQJbwHF5rd4EjN+Yi3oQD281k?=
 =?us-ascii?Q?xKH3Be6ymx1efR7A6xyfYCYy5q4lU++qlfzPKoMCBCZMi2nI7c1rND2sApaI?=
 =?us-ascii?Q?3zRTT5D0z97ydM0IE1ySJc4InzRVeMmnLiLbsVkZtJbJi7MXvLIOJ9bjDeyN?=
 =?us-ascii?Q?3eujBucydjAVpZsJ4sC1P6UQHZVBRCLS58jgniTd5/DdZMrxeQGkvqA67Akv?=
 =?us-ascii?Q?wpfRIqVYLdMdRTkC6QrFIPMnhmnYyP5yPWg3cMN/E/jdKh1hR0HFvcLdMSka?=
 =?us-ascii?Q?jxRJGyV2FzITFIaeMHYz7n09TwzfI7DGtqJX0pnuAGa0ilV5/XsWSf2yFWT2?=
 =?us-ascii?Q?RXw8fziw5WczwBBSbJxLCR5YZPGAncExzNeka2IRk6rpEgrbl1vGMaRfr37o?=
 =?us-ascii?Q?jNsQO3q+R3QA4h+ZM/PellStJH8sbnoUIwdb0DOypnHAc8XD7bjt3RqyR5ox?=
 =?us-ascii?Q?pN18hDl2UsfNsOUv22BjfMZ4p57pDaKc34XNvHSEAc1TaBhaYHVpGmbW+Irx?=
 =?us-ascii?Q?l2urvUADRMJW2t3rIZxOKs1odBH9JB9p1CzkfnFAaha0CjDtqw11yRP1WTpe?=
 =?us-ascii?Q?wDPWlV8e1QXqpebKjlDAL7Qhd2bLEWGIad3D4quUmmp7HdKexSgUWAiThpFy?=
 =?us-ascii?Q?hU2h6NozBXADdpTIMXnbFqFpxeuVFtrjvTuqcuvGOy/aaPOE4IpS9MThlcJ9?=
 =?us-ascii?Q?eqzN9gHZus0MCQ71tzxgGZwUzW5wpM98H474Cgc+vjysFCb+YGKLJnZ4D8CB?=
 =?us-ascii?Q?kz11ojaxbD6JE25xEpKBKnjLnReaJsRwwvlJxnfzerUf6lNiuw1u0gPHtNO5?=
 =?us-ascii?Q?0lwQ/JbxujNHXAtRyLfaiMqSLUGXOWh2PQwVGL4G5XvmNBsk1/xgz7ohNFIb?=
 =?us-ascii?Q?9OLfRaGEyx36eXfwcsWuCVTyu9JCqoQZW+1YwHi7hcrbHFYrOgRfYjqFf/Kl?=
 =?us-ascii?Q?LrJUKyFve6/fiwHorVwEyC41nLy4+DlJG3yHnnDvM1Ziy5qVLCwHXiv/olGY?=
 =?us-ascii?Q?6IqkYKYgqZuYVbFn1i9vGddDFSySn4/Sv55zCDWqJoL/IQePopxmShabkRee?=
 =?us-ascii?Q?zsiURy32Bcey5umwIcC16Pxl6zfvR9oHKVg0ahiDq22/u5h0x9tRpC+jM1R8?=
 =?us-ascii?Q?b9HPdOgPDj+1EXodZOE39ukgemuudbL2NfTeOq0EZgFWt79uuXlIT9mtfreh?=
 =?us-ascii?Q?Mhj6sZQJjdsw8+6QAdT7WPWuFvVjOe0EljVf1BhRlSkPgMhcXDNa70MM4hIj?=
 =?us-ascii?Q?XheCpGHB9/O/2F4iuqgk2ApYsi1act4qZMsn2hvJ/d8saiyYjbR+T5tSiqBI?=
 =?us-ascii?Q?cv5fyuTF0JKA0d9DEXzBev9rDH7yGv7QIRsBWbAPhQDW4pK1JgGMlIrm6vUd?=
 =?us-ascii?Q?+gJtS7K0SA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6bd04f6-e502-4587-7f80-08df51415686
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:28:37.8651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CohnAO4c+BCMn3YBGMK5o4Xt0C/f9+3U0eWinG7gT7m7OwMmCNY44puPvF1hqmlEmAUFmcgkFi72nvzs/EY25A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9243

On Wed, Dec 02, 2026 at 01:08:26PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
Found during AI review of a feature.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
Was not triggered.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
Although change issue was not triggered, change was tested against CX7.

