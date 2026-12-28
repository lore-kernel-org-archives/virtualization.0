Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443800;
	b=m253iuRPdQ1JgjBdIX6PwKL+TCimpWGGlLU62llTKmWx73wfCSObjzkFkm09W94J9wH9
	 oVGTQXMildphQGRWW0A80yPqf8np8aVqrs5Pt2xXUu5YIY+76aIWW4ONctRHGJo4awLwe
	 LbzlcRUfLReSe5OUHhb8gsCy0S9RYjpVycZXLbjbt8udvVoyJZcRi+XMccV2jfH61x4gC
	 aaF/3t4DKDWcKHOxyde7Lxeh1ifCg3pwBZIBFelNem2sR2yrgWCCAnO4ztJW66HRRGiY/
	 guo+6+bjcu77dLESC8qWXRKdNst3zNae7SQZm0kkxaV3cTLPEOZDtfGhynsv0gKjraw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443800;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g5v1tlMF/PWmRL7j/4IF6Zmu5SkVh026NuLWnhjeuHk=;
	b=AKZkolychLg7BRMwxW2jOo+QJrmmD+r0sbqNTnypld4BTZIOSepYWaRG/xRmy0ffMuW3
	 Bax3Hvg1deypT0/DLnmxMv+aw3z9z+5cCV2mOH2qAfLDkPMHzN1bF2FnTxRLIPjsknX+s
	 YOhjtyLgO+2YtgC9S0Zuk4UVQxREpFMXLxTPWbwh4C0E7avUmBG12JgJ9+Fqh62fJIwJ6
	 XhzUQ+gokT4B2iJQd087UsjxKeMDFe1Ab23Paf8G+h25TQklAHPPvy/Xg/XxSABr0Gr9K
	 7YlZzPigmzfV0qZoAdXUKKpv47ACeCFAO/80TWWrj3Om3BSmsPM1hTqGl/4buGsamZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=XBLEScjb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011028.outbound.protection.outlook.com [52.103.43.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF770606A687;
	Mon, 28 Dec 2026 07:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF770606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=XBLEScjb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFU+YdVH3/636Q4c8I2xp1Mc+T3Imqj0QpkH8KYy4lms5/Zz4cvbebdqE8wFDsGB2j7mk6ALtVlMrG7z23thXhzFYuo0eFjlcwmbkfgYrOdmMjL0v4QPVbbZxZbL0zfcLB6IrtMNTiYr9aXW+XSnhKhpXo6muF9Mfyhw8/swiCP//7lBPN7EGKlNk5GQPjwRCHbWn71RNlsnHSAmkStVAnKm9eUPLd1NRiPF+gQoywk6CvKmoUhI5ENz062BVGnojiI2fRH1gT0Pubk/wnUJx44MDvF4BF3x5rPNKrKhzvduDbsMy7Ef9BtcmMRtyt7NnyTSfFwo7MBzFTYtLZI9gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g5v1tlMF/PWmRL7j/4IF6Zmu5SkVh026NuLWnhjeuHk=;
 b=c6HBnY2c+HbTaOddKdmfEaoSrXEOJSOYgZaHXhG0aAgd8NQlniTqhzwVjVfQzxwy39aClKcGMgPHjqEu8hjYtWvHsBVjKljsUqS9vTWOa2sHCkrWBJbFBJ/TRhzWJP6ceDPuzJTvyQinxarGStJe2Vto8f0risHwWFa70yMWj4w+M2g1VGuIoG165rPLX9HnrBsoux8CLT+eM2nq27EV5hX4GvAiVXapC5lPUNRUaJh9DHt+02LzCDvRYanGuChV43tPfEr280A2NwRXf00BXFY12ZPMm8QQBTyGNTbypchOsnGnYmVur8jTEnudhehBr4KYZAUtMqF70/Dd1Q1Mkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g5v1tlMF/PWmRL7j/4IF6Zmu5SkVh026NuLWnhjeuHk=;
 b=XBLEScjbHCSrPkxg8BYkt7REt6VYj+hbNeBwpg7J/dus0BFjfUV34nc5xGNwECvldQQ/rh5y8FRP5ZQLTvbMRQe5KDiLIT0bzKllqA7Bimu40YidTFvRBb0Xt5f/ht37J5QosQUDq85La87RkBp2Ev6GQc7rAaT4ngT0Nnn3mqKxi652znuhU+bDd1N10PbBhz5VWhN68PiIDdN9EvCNWVaeBA8YDPGWIMmaVg0mUcdJKn7GnC7avT74SjosBvbRTTyeS85SjQJIEFk7mzZ9vHJgVIpgdpXfrcE8lRqgEulkF8sOhO97CLNBzmbdP/SGhkMJi7eXo8eVqWfH8i5ddg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY3PR01MB12017.jpnprd01.prod.outlook.com (2603:1096:400:408::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:43:14 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:43:14 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v3]_virtio=5Fnet:_fix_teardown_and_?=
	=?us-ascii?Q?queue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025184A80A917B03214A64DAE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <sashiko-reviews@lists.linux.dev>
Cc: <virtualization@lists.linux.dev>, 
	"Michael S. Tsirkin" <mst@redhat.com>, 
	"Eugenio Perez" <eperezma@redhat.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	<netdev@vger.kernel.org>
In-Reply-To: <sashiko-outbox-290052@kernel.org>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<sashiko-outbox-290052@kernel.org>
Date: Mon, 28 Dec 2026 07:43:11 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SL2P216CA0103.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:3::18) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <957b0f7e-6311-46d0-8f5d-f6a75c556cb9@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY3PR01MB12017:EE_
X-MS-Office365-Filtering-Correlation-Id: 26d2715f-e6f7-4bec-e8ba-08df64b63ad8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|25031999004|22091999003|23021999003|25010399006|4140399003|24021099003|55001999006|6090799003|12121999013|15080799012|261223233016899003|5072599009|51005399006|8060799015|19110799012|440099028|3412199025|4302099013|10035399007|1602099012|12091999003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aHhLNWZIQTlsWXZvWllVNmJhNG9TZXZsNzVoSW83R2RlNEl1VVhJSzdMWVla?=
 =?utf-8?B?VTg3RHNHU0d4V0RQYnBxVFZRV2RpZXkyTERGakdJSmtXRXlVWldlNWFZS2lt?=
 =?utf-8?B?RlVOamh3bmN1cXZobEVkeDRTMWROUWNXNjhWUUY4YkYvN09xTCtMZy9ieDIv?=
 =?utf-8?B?TmtQSmVRdTVSNUhpZUMvQ0UvcGZWUVNkaEZqbUxGeWxmVk9MMzZkWVpZV2JW?=
 =?utf-8?B?eGhraEt3dzdNUHdObzNLOTk2N3AveVhHcE5vc1UrOW80cmNkRm96M2o4TEU5?=
 =?utf-8?B?eGMyS0Z3OGlaZFNyVjNaRDdNcHhhaG5WdDdZNlVzL0ZrVVNxdG56ZFRNd1Qr?=
 =?utf-8?B?Z1FFUW92YnkyWXFQV21PZVhJV1d2RWRKcjVWbG1yZXNjRkNsc0xjWHFibkNE?=
 =?utf-8?B?WkRKTTBrMExrQk5VM1RUT1JQNXRvVHN3ak9xOTdKWGhMWWgwcGlxMnhxTGN5?=
 =?utf-8?B?MmlhZ0xXRzRjUDU5MUptajFScjV3LzdYSFIwc2JTaGxSTFRIeFpDdWFDOUlU?=
 =?utf-8?B?OE54Rk1jOHNab3dPVHBaZ1hhT01TSWo5MUIwUmx1UWh4VE5iWUdYZ1VrYXAz?=
 =?utf-8?B?aDQreXdJa0VPUS93Y250TEhWUVBETUFLWlhuMVpIejE3QThSUmtKa1VqOGYw?=
 =?utf-8?B?YU4zZ3ZoTWM4SHdmcUVJRTV5YzdlNmZOQzA2dUZRL2JsK2s0MWhoREZMNWpy?=
 =?utf-8?B?Wkc5dG8wcWNydXY0N1NINWdBUTVVZHFabmJ3cjJ1WjA5OTEra2NFRU1RMGpo?=
 =?utf-8?B?Mll4am5pUDNZSm1QZUxzWGhYd0VkQ20xWXNnUDZTcnpLU0Z0OXp5UUhBS3dz?=
 =?utf-8?B?eHBxVnlSYlJtL0JjZXdJR1FZZGttY3lWRE5TUGduME1IKzkrbjhneTdPMTY5?=
 =?utf-8?B?YTUrTk53dmFjZjFtbndZU3QzUGZ5OGcvMDFHZHZ1bnM2ZUlBRWMvaTJmVWdx?=
 =?utf-8?B?YktNeWxMS2JlMGlSWnFxQy9EOXNkTjhtMmxZS0pzL0g3dHNhWGRhYW5kcTNl?=
 =?utf-8?B?TEJNOU1xZFR0R2RKeSs1b3FmYm9uQ3dRNFlpMUJCVGtOMkZYWnNOOHhUMkp2?=
 =?utf-8?B?cTM1QjVhUzEzRnlnWm4vZ2hYd3k5TTc1clhKMSsyUXMySU1NQ05FT25rZ2tQ?=
 =?utf-8?B?WXVkWmlVQ3RwcVlQZzRWeUYrZ0xXWXVJM3VjQmYrUzlLakpQSm1vWVA0SUpp?=
 =?utf-8?B?enJhQTNZSHBNU2J4bEpXdFhGVUpvM2wzaTkySFJSaG0xSjZjYkhnSkMxaEUz?=
 =?utf-8?B?ZGdmb3VCQzJuQ3BOclhPN2g4bjdOMGg2eUIvYTNXdFJsK1JNVFpzaUdGNGha?=
 =?utf-8?B?bDRBTUJFV1RwVVpmWU9CNmxtMnJ1TkdOcDNZMzQ3RjEyZlZSYzd0UDY5L1c3?=
 =?utf-8?B?ZTg0WnV2cGR4ZEUyTGY1aEVaRU8wQ3RwUkQ2QzZwZTQ3U3lEN1A0VG5mNi9I?=
 =?utf-8?B?RFJDWGlDdXFTWWxUVWZaRzlCMVdCbnVoZmg5alRuSVZoN0ZXTEZ0MnlkNGZH?=
 =?utf-8?B?RWZVN2liZTVJYkhsbXA4Mk1TWDhtdUVNWFBNTjN5VEY2dlR2QVdlblQ2RWNB?=
 =?utf-8?Q?CeHsEH5EWczbm/5T0zQya6WWcVTNinDhvV4fBqrstIsXV9?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ai9nZjl0NDhDN1dlNEFCTUY2bUI3cUNkSVFDYmRLL1U0RzYxaHpiTmlRNnlo?=
 =?utf-8?B?TnlhaS9tU1g4SXZNaFAraThJS1ZZK1FUSVppR2JJdHBEL05hc1F4MW9sOE5w?=
 =?utf-8?B?ZDZhZ1JDenNmU05IL3pxT0ZQamtoTjZocE94aUFMSU0yNm9RY0tYMm03Sm9i?=
 =?utf-8?B?d2pFUmZ3VHJ1dUVLY3JuemR3ZEoreS92dHpkTmlJeVNQaGlqSnVEWkVXbFhZ?=
 =?utf-8?B?aGljaFZzQXJzSmNGOUwzbERDaWRZUWJGQm5zcG5XbVg3bythUFdzZ1ZvZWt2?=
 =?utf-8?B?R2ZiUkR5cS8xNUU1TW1pR0JkWGVTU1hFWjZHcFc1eFJFR1M4QzRhZmxDeXJR?=
 =?utf-8?B?a2JXbk5xZ0xjZlZFR05TTG9LQ3ZrTkNhcGR3QS9raXhwd0xxWWVEU2VsQWsr?=
 =?utf-8?B?VmNsS2NjdWZiZEpyQzhEMGJidmJmMXZJZzdtNUIrdjk0bTVGRDY0ZkVwMFhG?=
 =?utf-8?B?Q0VlMzUvVUZuU0I5NnovOUhaQjByRS9UaGk2Qi9Xck1USnpyVlcrSDhyT2g4?=
 =?utf-8?B?K0V0NGJWS2dLdUtwMjhxRHQwbDhic29HcjQ4eWRGOVNtS1VYbkhYNG4zRTA1?=
 =?utf-8?B?M1hUbG05RU5lZkNnNnRVUWhMcGFwVHRldkdQWlgrdVY1TWk3QXB4ak8wSDhy?=
 =?utf-8?B?cmRPQ3M1OWlsZkN1UnFUZTdpR0h5bGlnLzIvS2xBNDkxMFAvckpPb0I5QXlO?=
 =?utf-8?B?c0VROUJFdHNXc2xieGR3SElmN29iTG81clJ2ZkpDaFVwOHE4NTBrWENnczNo?=
 =?utf-8?B?ZWdvS040dnlxUzRqNmVaOFQ0VWQ3SXlIZlZVTHZxQmd4OTl3aGRMaWU5REpK?=
 =?utf-8?B?RHl1Y0ovRWJEMUYwdzc2SUw2VEhPYldiR0o1NDJMejhLTE0xVW5mZDd1OXFz?=
 =?utf-8?B?Z3UxZWZHZVpobUowd3BmZWtvd09nUUxQakZpVWRsckFDd2h4UlNKTEl6V2xD?=
 =?utf-8?B?T2xUaER0T3BQSXZXZkF6cEl0UU5jUjhPMm9KejJvQS9DUjgvU3ZsRlIxa3Jl?=
 =?utf-8?B?U1lxUTQ1Um1acjZnNlhnSGd2dC9ZbGtwN3Z2WjZXWEY0UFVndnNGckFNSDQ4?=
 =?utf-8?B?MGp3ZlUrSFpVNVRmdFo4Yng5QklnbjVWSVlLM29zRmhjVUVlWmcraDhxYmpR?=
 =?utf-8?B?QjdRL2o5SEpaVUV4cmtraXdNMzhjMmZrZnp4cXIwMWNIVkRjWVpGazNsQ21p?=
 =?utf-8?B?eVN2M3dRYTQxcUNPVjVxbUR0QUlEc2M1dEdobnpCMEw2bUwwN2EyN3ZETjNV?=
 =?utf-8?B?Q3NKNlJ1Qk9LaWVsWURKYzJmaWpEYmsrYzk2eTVCcWJlSXhTaEtUaEtuOWZ4?=
 =?utf-8?B?c2JpTEZrS0wzZU9aNUJCcU5zdHRDcUU2N0ZuSHl0N0pHNEp1S0dCYjNCY3JO?=
 =?utf-8?B?OVJVZU5tUEEzUXJkZlhPRnpDMVNldVR4UVRLMTFPY2lTdzl3SUhiUC96VmNL?=
 =?utf-8?B?QmJHWEtDM1dsc1B1aVZqeVBXOUpodTdqMk9yMUdZT0UvRi9JWWtjSjVubGJO?=
 =?utf-8?B?Ry9UdlhVTnV0cVpqMitncTlFYk5LdC9ZWVdlbnFEYU9LWXFYMjltNU82SEdM?=
 =?utf-8?B?ckJIMkd1TnNoNitxZGFzajlZWFlYT21oa0x3aFNYR3hHbW5GVFpxRVl4VnRK?=
 =?utf-8?B?b2VuU0pTaEFDS09EQWhzdk1VdDkrMDE5TmJGcitxakEzNGRDbE0vMGttUXNt?=
 =?utf-8?B?cGR2RENCbm1EK0JrYXh1aXEvTDZzNjU4dm4zeUVoNTlENzFOTkl3Y2oydkp4?=
 =?utf-8?B?OWVZRlRwenVLWlBicklvUHdVN1hjdmlCYjhPRnZiRkdBWFVtcTQ0TUk0QTRn?=
 =?utf-8?B?ZFZLbDYxWXJvY1hiKzcyS1FHcSt3MWZtcE9vaHA4azMweDlBS0hxdnpkcCsw?=
 =?utf-8?B?UWJDNHpmOGo2QlJLRGR2UTN2cDVsSUNYeFpabXFPa0ZkV09VOGh3bnhYdm1p?=
 =?utf-8?Q?urjMm3xmmafzy+2gCLOQlZy0tsGqx8Yj?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 26d2715f-e6f7-4bec-e8ba-08df64b63ad8
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:43:14.6828
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB12017

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] virtio_net: raw pointer guards and post-kfree NULLing bypass
>   detached flag
> --
>
> commit f3059fddcd352a9e1b34d1c17b3dbe21d70d80d1
> Author: Jiaming Fan <fan.jiaming@hotmail.com>
>
> virtio_net: fix teardown and queue access after a failed restore
>
> This commit guards queue accesses, teardown, and close paths when the
> virtio-net device is detached after a failed restore, and moves
> detach/attach under rtnl_lock().
>
> Link: https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gma=
il.com/
>
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index 5eef2c3159638..a4227c40a91ae 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
>
> [ ... ]
>
> > @@ -6416,6 +6456,9 @@ static void virtnet_free_queues(struct virtnet_in=
fo *vi)
> >  	kfree(vi->rq);
> >  	kfree(vi->sq);
> >  	kfree(vi->ctrl);
> > +	vi->rq =3D NULL;
> > +	vi->sq =3D NULL;
> > +	vi->ctrl =3D NULL;
> >  }
>
> [Severity: Medium]
> Can clearing vi->rq, vi->sq, and vi->ctrl after synchronize_net() and kfr=
ee()
> still expose freed pointers to concurrent readers?
>
> The commit message says the detached flag guards queue accesses, yet
> virtnet_send_command_reply(), virtnet_stats(), virtnet_get_queue_stats_rx=
(),
> virtnet_get_queue_stats_tx(), virtnet_xdp(), and
> mergeable_rx_buffer_size_show() check raw pointers instead.
>
> Because virtnet_free_queues() clears the pointers after synchronize_net()=
 and
> kfree() (and leaves vi->cvq dangling), a concurrent reader such as a
> non-freezable kernel worker calling virtnet_stats() bypasses both
> netif_device_detach() and the grace period:

a concurrent reader such as a non-freezable kernel worker...

I already said that =EF=BC=9A
this kworker is a pre-existing issue that has already been identified as ou=
t-of-scope in the commit message

> CPU0 (virtnet_freeze)             CPU1 (kworker)
> virtnet_freeze_down()
>   netif_device_detach(dev)
> remove_vq_common()
>   virtnet_free_queues()
>     synchronize_net()
>     kfree(vi->rq)
>                                   virtnet_stats()
>                                     if (vi->rq)
>                                       &vi->rq[i]  <-- use-after-free
>     vi->rq =3D NULL
>
> The error path in virtnet_alloc_queues() similarly calls kfree() on vi->s=
q and
> vi->ctrl before setting them to NULL.
>
> Checking netif_device_present() (or virtnet_present() for lockless reader=
s) at
> these entry points would match the commit message, serialize rtnl_lock()
> callbacks against remove_vq_common() and init_vqs(), and pair with
> synchronize_net() and smp_rmb().
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OS3PR01MB1025190F=
862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com?part=3D1
>
