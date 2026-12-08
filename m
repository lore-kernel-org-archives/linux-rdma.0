Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796741335;
	b=42KxFPPOcn3AunCNoC4ZCbTvegnWkIELi+85exaXUX+ZyK5+99XvyDUNMShYqn36HsvW
	 2wUxNoSVVd34vQBvntJwXgcu+THNDv0FlL9W5ws1PNv4HiX9oA9KKq4vN7BvKeIgU80lb
	 vkTk/Xa+p6v8Rl79CEazcAzXXT1B67P+PCxYjEQvcIA5UHthpoDJ+qAtFVLbMbAjw8RQJ
	 NRC0kHX5Q75qWwVSblBGpd9yPVb1EbWJjxJVJ7QJSL6H1e+ap5PIb68WCmX39awNahRq5
	 +z5QDHZctsVmr+ZIPn1q9iAvcREAreAynRk0MjyE4q8kmZ19Hjbgn5G2TSjCcwaqBOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741335;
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
	bh=4DTB81WwPh7+CrmO0eqXgWWfjAwRFggL0f58CoIxMxs=;
	b=ILe/9gTS/syaqZNb7M7ANiZ8WeVrGgOO9FN/V+2Ww2AtspaQwS9ow7powNKmptPda3iH
	 kKVQAvWs7HqXOLzuKkkNcRoIaNmSoZRrUWVcK5bNQ+MnMyu4jp3Ula0XCuKkj7NifPwBU
	 JGbpLb/8zhxFEbDos/T6qjJQhB7yzA/1zJvThNKJdAYTMoz6yXO3bVCzhnoVsyietiFtV
	 w/9Kso+kp9XMqAj9DrGeViHGwxcU1XdCDh378V+ndCxS+tdeGkRAHvbnEBwAYUW2txzga
	 7Vo0GjTcUoyRzQejANLHNNBCPm9o15LHuu+7YDNNyyO17SJwOMmOQ8Jqveqt3EjMSAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n4lBt7a+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010057.outbound.protection.outlook.com [52.101.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8A1606A32D;
	Tue,  8 Dec 2026 14:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n4lBt7a+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qjRB3vvxBWQsKjjzxzxeV3PCLDhL2mJjL03BOqtiK87VAWdnsAGBsUGMgA5bkrH6QQaotfzIZ2vaUVrbun/W27HxbJ+36PFiqoUHTPN2O5/+oYmmNDzYaVwhpsVmizjugg5lTqauqls4qLHB8wnP0x1k9m2xoV74UUt74m7tqFCHvEpOFoaTsGNosIu2Gm20R6MjyFJP2WX+SnPhVLe0G2qWJdDbC3TsjdMvRVyzReL/RqGMhwQ2Cb+BPnmw0Pcf8x1J3YuQcNJIcEIShH8y2H/RmnIwGCjQwofPTzEIkcVJBFmiiz9+9PsQPHtdOnZS+H4fA9/jS9BpVZMYf+/h5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4DTB81WwPh7+CrmO0eqXgWWfjAwRFggL0f58CoIxMxs=;
 b=Qp8B/G2QGdib7GwqQIzB2hKc1cFVJa+ZBhAzGE9i1Gf/4Q+2LqZwCr+CgFTgKAXhwQS5r+Dc5HtI/4gEfyxSWD0D6uiR6WdKu1bgRQg2Gl7W/xMhVfZnUB+6E+DE6TvAygxJ6kY8Zo3d9dZielV27fGos3GE1UmxuM5I7MdoHRRoDEDkb2j9TX8ZEto8kWMkKvBjOtxJRCDo61vEZ2f1FoDjT0vBouOHwA0mKhnuMOpS4YIKePuUn9znNUWGZUCaYPs2oWJbGjmku13lJr311P52/7i7PiARPQWoM40YFiS8doqTkP+/GwNiM5iFQsN/keE0A56JWIdnaFc4YWeZ7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4DTB81WwPh7+CrmO0eqXgWWfjAwRFggL0f58CoIxMxs=;
 b=n4lBt7a+1SNHyVQW37vwMX7ntu3jTHGaxEsbsbvaZ6qiKzhb67APpy1lYw8yjxpq1THznNIgeFuwCoSgOxNwMKdvpvp+dAVGmXbE586TOg4T+OxtqOBvD/6FQJxb2TORaw1WLkZ2mUc9GWn3cvKnUrXRuVkvIrWVKSloQXANs4rxqxGBAiU7gZ2YeyyNl84DytxbTGMDV6Va8NmSSUWAXzO7iSsiBUyCRprU1FsMK3HTdKdxIjUvzX5G6pnKPgKc6+ftGQvc6io1NtOK1jOsfUjndmw7mGkhMK0CC04oCVvPSQDmqy6ITvUl5Bfovnr8vVWL8m7cJrG/8VzdF/LGyA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV0PR12MB668237.namprd12.prod.outlook.com (2603:10b6:408:3f9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:47:42 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:47:41 +0000
Date: Tue, 8 Dec 2026 16:47:34 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Tim Menninger <tmenninger@everpuredata.com>
Cc: leon@kernel.org, jgg@ziepe.ca, bharat@chelsio.com, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
	slingappa@everpuredata.com, rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address
 selection
Message-ID: <20261208144734.GA1087364@shredder>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
 <20261203234720.2428689-2-tmenninger@everpuredata.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203234720.2428689-2-tmenninger@everpuredata.com>
X-ClientProxiedBy: TL2P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::16) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV0PR12MB668237:EE_
X-MS-Office365-Filtering-Correlation-Id: f6cdefd5-0297-473a-5192-08df553a363c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261026130827099003|261026121527099003|261028144727099003|261022115727099003|261021123027099003|261021135927099003|261021130227099003|261021121427099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	CazsjGYGW5DfyXjvLmcyUM61JE5wIHZfEJziNdcwSESoROEBd6l2myd6eNLqpnZY0sFzvqbRTUv8LzX0T5O3TDnrcSUOOj3ChNNizxZKh59LqDmfyobGVzc3jCPYtmoVgj+eWtPF+htnrDr1f5RbiCO6OKYA5wnYIrSMtGJc5QS5BNaZfzgrcE0+PvYU1F7/wXKkIyBXs04jzu3S+tyj/POJj2Opw/WuAtl84M35Leg45nUAt8f0wLgVZK8WDqRaZIbZRYYSDxaXmoL/+PPKhsHurVV4dsoWAqcg4ARnfbgnxriGq3061j10Y+iT6SYm8PJlKwmegPPTt1cBbAZglEbOBYjW/9ZsC57UIJv3hLe75S2GopE46DkfxtevWQ28sy2ZEYtF4GDbR9qzm9W2ZgR2vObsHhc1g4xqV8Fk4SQ7Lp7Ax2mkgOF3AhikSsGdTXz9JqndXXYgWVfyY9TyB4EYprh6lfZTYUD0zEMz0QNuT5nukN6sgNFG/Y1VX0LdrvvU+XXWbeZbHUKpiqVa0pznQbhYy3rbCS3lHDz5avPFa0ql/k4TxrW09sNumeijISTyNatHuAmXlnclXo6tTu8zGF7OszFBqSHp6ogpZ8HSIBNXwCz5CzALmR4fdYWz2KjjRqgMBmNA3uZEbbBpMdSWGKlN7woK46R7wKsHxKU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261026130827099003)(261026121527099003)(261028144727099003)(261022115727099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021121427099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iuFUjWVkfouln1ovIdfr1UvJ12bcqetAUQX1CApjHHML3Ew4G1HIuUKP3UTh?=
 =?us-ascii?Q?0dCLNWjcLjxMFrIPDHp2kWwDNqL0ftiMSI7tke+/8XD0lCAxvkeLss+K5oOb?=
 =?us-ascii?Q?+5Zf2J0awOXfazocd3tKwVc+0zKIfnOYy0Jith4vvGd/k55Uu4udma5fmx8z?=
 =?us-ascii?Q?SPXwGDd8KL+kz/ZKU/UUYhxor87ezTfstcV5zNah1kAr3EwnF2LeNwRMiMaf?=
 =?us-ascii?Q?yHeWdnRkPhlKrvKXL/OEC8U1MyjQ2fS9vIAPPcTgeuAL4OGRIwwkH4Ua0yPx?=
 =?us-ascii?Q?M6E1UL8Lx7EsYG/fBZnHOH9Drt8QRwv2dcYd6JaeuSwIOg2sFLFl49n8V3E1?=
 =?us-ascii?Q?Et833HFPGsinAQ61mbe4zG8OIl2KIVa0xwV3W7M2J1BmowHob9GBMxov7xYP?=
 =?us-ascii?Q?j/jp6gpPFjDAVzrGBiI0Vp9K61gnJSZ9AOWf1RE7rlyeb09H1AyD85vXlQT9?=
 =?us-ascii?Q?UkKx09r/70yBEcjlQdZvKlU6ubj8EidbyujBJt7wjTt3E3FCk0Mz5UD/+GgD?=
 =?us-ascii?Q?2WvgkTifqqGTMw0Df4ttS88mOo/pWGFGDrf08jfkU11YqPmjAP0dXtqSUt3x?=
 =?us-ascii?Q?90koLAuXbhotgyuhDouzEUgy3JYUzjBUMsIiF7RS5Poyj0jAckY/JWBlkaT/?=
 =?us-ascii?Q?ed+l3q9E2nBEwGxuzKdda1YcHb09/Upi9ujqLHGsPqdJJfSqb9lKm4s2oFaf?=
 =?us-ascii?Q?OgSacL08ydYhwkmVGtRLePegpYX7O5ixUHbVYg6yUqM4+zuCruKJ6eIamqtG?=
 =?us-ascii?Q?l8m6mDrlzlh8qaCJfiV2HmUUJPpaQDTMbqJpsesNMOa78W9TijcAV4SMOVPf?=
 =?us-ascii?Q?no5mPETRZjsUVsn939MTrzPEwEvD/3vve9P6zs/nqBnj8yvf8ztHenZv6GRu?=
 =?us-ascii?Q?bwLN7m1zkv9VnNCnrbgx5+8fX53v1VMlmxDrdPd4/H7/0uL7klQRvXkbscdz?=
 =?us-ascii?Q?1VLZ3s6IGXb5Q4fniiEtzTOeT0Rg6tHrcKsiUw8XwEeWeZZwNp03xzzlWFbs?=
 =?us-ascii?Q?wsP5uhjmxH0M7JYZYHhLzxECAn+cPH1ZFJmdZN6vQNXHGR7GuZa5QvJT75zc?=
 =?us-ascii?Q?kePqVeS80TnmByrrY/i+O7o+Z/uIj7eVtA24w5VJwOQ8Y7IT+C+7uwJJqXH1?=
 =?us-ascii?Q?EqVPlJ51ieaCEs1axRgRDBHKKdETAktMr5+RTI3AHYT/1PZyXnzfzcSARjnv?=
 =?us-ascii?Q?7LBhnXwloX6+c9hOHlaiFRbFGbN+WNM49cesIuIDBB/FdrCl4pXEkBjRc6/K?=
 =?us-ascii?Q?36WdhwMPzWOsXTp2FkfAMrUqBSpHPVUa715q8xTGoFqgQWWwxQJaqCugVdGh?=
 =?us-ascii?Q?wbNPr7TwTWq0lUT7uLZe16ezXczFS+TrZIsnNrZFr4S3L76LOnxZFBV0j3rs?=
 =?us-ascii?Q?1mehg8vbH9vu0fjkHCnwt+pjOh0l0V0Q7a/yPfFV2mGpc0QjpIFc+qfdTBBG?=
 =?us-ascii?Q?MCYq6Lgf2OXgPRW5o/kuYEOOvpHSfX7E7Dafa0HsHNy2+oS8N5gWjEVIFKoT?=
 =?us-ascii?Q?HXiTibjBqfr1dFpX5wWpq9h3MnUCAeUwKnKl0VrNWZbbCYQiuz/rzw3vVSLJ?=
 =?us-ascii?Q?2xeHPWcD1Hn03FNQeRW1d1JAehVyhjKFQHox45fAsn5CTwh+vXfH6/zrhkzf?=
 =?us-ascii?Q?Bp92DmLoVNg7/jYk+XQuIaLDHk7eXEO++eHFi1LC4ec84AjN5IvE9Bz7hYS1?=
 =?us-ascii?Q?fk2eGBmp5gCQQ8owhwE4IyAnlQy8JiCXXMkMSVJC2+CldVFv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6cdefd5-0297-473a-5192-08df553a363c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:47:41.7790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vbaBXehqqoxVsKHDP/rI9glsaOSoJ7jR9Xo3tDSMz+EUNsA/vmFzEEpDunTGwF4M/tL1iXHWdb0ocDR5LlSl5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB668237

On Thu, Dec 03, 2026 at 11:47:18PM +0000, Tim Menninger wrote:
> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index cb648c839431..6627dac626e8 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1162,7 +1162,8 @@ static int ip6_dst_lookup_tail(struct net *net, const struct sock *sk,
>  
>  		rcu_read_lock();
>  		from = rt ? rcu_dereference(rt->from) : NULL;
> -		err = ip6_route_get_saddr(net, from, &fl6->daddr,
> +		err = ip6_route_get_saddr(net, from, rt ? &rt->dst : NULL,
> +					  &fl6->daddr,
>  					  sk ? READ_ONCE(inet6_sk(sk)->srcprefs) : 0,
>  					  fl6->flowi6_l3mdev,
>  					  &fl6->saddr);

tl;dr:

I have a patchset that solves related problems with nexthop objects and
it can solve this problem as a follow-up. My preference would be for you
to send the RDMA patch to the RDMA tree - unless the RDMA maintainers
prefer to wait - while I solve these problems in net-next (these aren't
regressions, always broken).

I will add your Reported-by on the relevant patch (it won't be in the
first series, only the follow-up).

Long version:

With nexthop objects, the dst entry that you get from the route lookup
was not necessarily created by the route that matched. IOW, rt->from can
be wrong, which means that the source address can be derived from the
wrong route.

This can happen because multiple routes can use a single nexthop object
and the dst entry cached in the nexthop was only created by one of them.

My solution is to augment the route lookup APIs with a result argument
(similar to IPv4) which encodes the route that was matched and the
nexthop that was selected. Relevant snippet from the source address
selection part [1].

Given I already have the lookup result in ip6_dst_lookup_tail(), I can
simply pass it to ip6_route_get_saddr() and derive from it the correct
source address. Something like [2] (partial diff).

[1]
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 3cc911f6618e..672af8b6c7ee 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1154,14 +1154,12 @@ static int ip6_dst_lookup_tail(struct net *net, const struct sock *sk,
 	 * that's why we try it again later.
 	 */
 	if (ipv6_addr_any(&fl6->saddr)) {
+		struct fib6_result res = {};
 		struct fib6_info *from;
-		struct rt6_info *rt;
-
-		*dst = ip6_route_output(net, sk, fl6);
-		rt = (*dst)->error ? NULL : dst_rt6_info(*dst);
 
 		rcu_read_lock();
-		from = rt ? rcu_dereference(rt->from) : NULL;
+		*dst = ip6_route_output_rcu(net, sk, fl6, &res, 0);
+		from = (*dst)->error ? NULL : res.f6i;
 		err = ip6_route_get_saddr(net, from, &fl6->daddr,
 					  sk ? READ_ONCE(inet6_sk(sk)->srcprefs) : 0,
 					  fl6->flowi6_l3mdev,

[2]
diff --git a/include/net/ip6_route.h b/include/net/ip6_route.h
index 14834a8ef0bf..ba3e628b8fe1 100644
--- a/include/net/ip6_route.h
+++ b/include/net/ip6_route.h
@@ -146,11 +146,13 @@ void rt6_flush_exceptions(struct fib6_info *f6i);
 void rt6_age_exceptions(struct fib6_info *f6i, struct fib6_gc_args *gc_args,
 			unsigned long now);
 
-static inline int ip6_route_get_saddr(struct net *net, struct fib6_info *f6i,
+static inline int ip6_route_get_saddr(struct net *net,
+				      const struct fib6_result *res,
 				      const struct in6_addr *daddr,
 				      unsigned int prefs, int l3mdev_index,
 				      struct in6_addr *saddr)
 {
+	struct fib6_info *f6i = res ? res->f6i : NULL;
 	struct net_device *l3mdev;
 	struct net_device *dev;
 	bool same_vrf;
@@ -160,7 +162,7 @@ static inline int ip6_route_get_saddr(struct net *net, struct fib6_info *f6i,
 
 	l3mdev = dev_get_by_index_rcu(net, l3mdev_index);
 	if (!f6i || !f6i->fib6_prefsrc.plen || l3mdev)
-		dev = f6i ? fib6_info_nh_dev(f6i) : NULL;
+		dev = res ? res->nh->fib_nh_dev : NULL;
 	same_vrf = !l3mdev || l3mdev_master_dev_rcu(dev) == l3mdev;
 	if (f6i && f6i->fib6_prefsrc.plen && same_vrf)
 		*saddr = f6i->fib6_prefsrc.addr;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 672af8b6c7ee..9ffd426176cc 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1155,12 +1155,11 @@ static int ip6_dst_lookup_tail(struct net *net, const struct sock *sk,
 	 */
 	if (ipv6_addr_any(&fl6->saddr)) {
 		struct fib6_result res = {};
-		struct fib6_info *from;
 
 		rcu_read_lock();
 		*dst = ip6_route_output_rcu(net, sk, fl6, &res, 0);
-		from = (*dst)->error ? NULL : res.f6i;
-		err = ip6_route_get_saddr(net, from, &fl6->daddr,
+		err = ip6_route_get_saddr(net, (*dst)->error ? NULL : &res,
+					  &fl6->daddr,
 					  sk ? READ_ONCE(inet6_sk(sk)->srcprefs) : 0,
 					  fl6->flowi6_l3mdev,
 					  &fl6->saddr);
