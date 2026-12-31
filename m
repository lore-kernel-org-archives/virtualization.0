Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728976;
	b=4lR1veWMGKm6hZqQBvnB77zbHsvn6s1NxKmWPKB2YmZorx723S+2UZxHxCT1b5Ddj4S7
	 EuY42xkPsACfadPZQyG4XHn6trW1X/YxDYjaYRaMMN5SIH4kMDSUhFlZu2GCEHhoB/dNO
	 afZfWuxQHXhu2oDgoazvzoCgZZisJJ79T2Wo5TMK+0FrUK9HpqE2PKw8jdrMviDKZ2DQ9
	 y5QuD05k8FZYuzIQqmSlaMf/R9GeTdDdBEyBs7YOtpeIk35fB9crqf/UWWGgzXXKzF+uL
	 KTygOllWjBRB9rMjrDfVtfF22F+pfSMrglLK5j+/2AUV+L/G3g0jY9dgNmpdkNkpqsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2cL7pV84yt0QRrRiZyAIIiZTqhmNw41ZqhIWEtk1vmU=;
	b=rFoHoLOVI5XMtdU3jECZOtPZQOUITX2VQ9DJzs2o6m5NxpN+cagObyXdVPAGer0j49Ye
	 UhTZ/xj+Fd/8niLfeHka6MKNIVqgDvNimIFPOkVNpHVco71EuiDeWcVORb7E1ltcQL2Zn
	 gw6wXrxO7rvF2ojSjYXlJrRT3MHl4WzpQsCChNVCWCWAc3h4A5ntI/VoCsEpijm+zBsz9
	 451w0TjUkDlvENEJ1cIMoAm/ULJezj7xphWZgZp/ZBAKUt8Z/z2gsIthwwHHl49NY6c/i
	 /IpGi4SgzApNSkQTRMLcoknDVE1+ZzhbM6aIAJlWqiFt9sw+wxhpzJhp6t1krTuvcgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FEmQ6zNe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011029.outbound.protection.outlook.com [52.103.66.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714C6606A685
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 14:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714C6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FEmQ6zNe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HR12o/rUNf+vGIHGgv2A62eyeFvtRE75yVllh4uOGUOrTV3aWPgtyIoo3PyLbDqTB1pzywwmRIuQ7YnoJwLhhyrLX2O4Fi/5BUV2/CouwXdtbYOaZq9b6qQBfIogVgfipwG4TqWCtIlanxD+SF0G274GoF3HKOKZjWkcnTQihqFFhibvijY9FErXtQd6epRZj03GpHNU1JoD/idIy1xM1pwPweBvFRfys9cGnuqQrUP0yoDUn4jY0KRn3fmAs2LACdsVqKt5T5Ncb/XMmXrz4sh4d/BxN6XJ+HvpuJsrKzZT3MZiA15Bn9mLM9FDQ36mygL4oDJXQJtTTMxYByIbvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2cL7pV84yt0QRrRiZyAIIiZTqhmNw41ZqhIWEtk1vmU=;
 b=tTfcILFCuHmPf7WhI1SXVJkgwZlgQ/CTvLBuqwDQ/hMGm4JS276B5zlbTUwYh9fYGrv1Q9WmL1ujurH3TDM54gP+reuru4T7PqadRXQS20PxZk17mtWQ7DFqT9JLb9/fuuFyxIyPLjIaaOURMiqhDfTywhxE/9ulRzWUo5FBxLhpiD6i5G/ThlUskxFKr2Py5VuPi4x86OjXUlGr7se3bV6SRPXjJKPGqxGokpLhiPpPpPddOmcEx+o2BwTCKZ+QijzNGIW05Jj5tu88cljuIsuJlOwR8DGYYeVNafSuzkr4FKkDYOwFYHW0TpL4L14IM1JAtYJ/p8k/2qN3K+HPAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2cL7pV84yt0QRrRiZyAIIiZTqhmNw41ZqhIWEtk1vmU=;
 b=FEmQ6zNelicI8TuNPgekVItNF2y0+Ok7dV8zxelaKyHFLMEcxUL8mFDoYHgW68DjiV7k2btxeLfYYW6jCaI2JyRxKvcnOQodGKyzXh62EJfxTnxXIPyG0fpxVv6xVr7wyoUwewDdIScy0mwGGzBJZLsADJ/Zr6Me+cdxXa4WdZcT7Qc1sPVIaPtx2cVAoLuct0+bNUblfO6we9dSZsPJ8pc1duxARwR6YD/eIxHyzjXtmsqsgJY3nPLdhYcOhvmtGeTqFsNEbSQMcFEqnFT1ix6S/8iK/NSzCsXECdYkEs9cqYXgshPYSL/IZc4tGOW5S0T/5RQxF3UxL2wlHaGdyQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OS9PR01MB666023.jpnprd01.prod.outlook.com (2603:1096:604:513::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Thu, 31 Dec
 2026 14:56:10 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 14:56:10 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_v3]_virtio=5Fnet:_fix_teardown_and_?=
	=?us-ascii?Q?queue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025181BFDD3132A36DE0D733E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Paolo Abeni" <pabeni@redhat.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>
In-Reply-To: <20261230121632.6bdd9c58@kernel.org>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20261230121632.6bdd9c58@kernel.org>
Date: Thu, 31 Dec 2026 14:56:05 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0044.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::18) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <832054d4-a010-4342-a2d5-bde2c9c89d00@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OS9PR01MB666023:EE_
X-MS-Office365-Filtering-Correlation-Id: e13a452c-0861-450f-4929-08df674e34ac
X-MS-Exchange-SLBlob-MailProps:
	P1EfU6pZOd/ur0QDa6YmBjuOVf78JKon7osI/bjZeTac+OR3SqCkVqvrnQTqjUKaHq940YdXRJP+6Ro98b1Nsf9vEm0gh5f040oRfF2KUQbIrUlxgTBk7D7BfE4ce5sud4P2PDDX4KszMaWU9vFVpgmrCbNPcAvO0NKU7pKCLlFWyQKwN6a/vuH0FjqqfQ2rZ+d2BJ4Ikuq9sqOBVojdNL5elyyNbjNYE6vXnG2Y6osHl2h/gV6Enn7CnTsQ5T/0oEYh2oXn5o0KhufmIIo46wy02JmyYba/Aw+0SSfLHUFo3wonru4bwgtUBwlqxS+ZuotyhCbUTIHHYHRi2xy8UaPGY4h8tF0AkRboeKOgvLpSLJfK5TxNDAvPZL4WedGG/4b4aEoRmbfbE1dF2Ftk3U5MBRJiA0hzO1ab0LxD9+c7xOjuocN3ZIzK5uvFauF7QmprsO5+w/kC9NMGuHmRI/2FA64J8v7bKIoMrlS8HvJ9sl/+ldydbqCowt8/TqAkJrE443LPi/56fX9BMmRPsCcWMbIP4xcPRDl/G53OtvyDPWfcm4lls8ErAsIMM4tEHFzo+NYGBE+re7JKWGHvbx2+kZvqBkTXi2yLhMbIBnDrOFkW0Dqv4ms3KfZtufuI/15isgfeKsayyweVsIZARRAohGRife/qTbUsXzU3CSl+A3tXBLuAFDd6GTk5uztxHVQxkcEgoPFc+lFiofdb4UO2F7HL2VRTeMZ/aQgrijIsUUdDu04zAiDjD9c4mvYqRMi3ffMB9ayagBoet22EEDCZCf34TaxeE48zNNBmW25E8B3b2EoYqg==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|8060799015|19110799012|261223233016899003|51005399006|5072599009|55001999006|15080799012|25031999004|22091999003|23021999003|24121999003|24021099003|25010399006|3412199025|440099028|10035399007|4302099013|40105399003|12091999003|1602099012;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?aldLeGdsY2J0WjlXUzZXMmNoeE5Kbko1MmVLcThya2M3YUlQQ3ZweUpFeU04?=
 =?utf-8?B?WFZnRkI2Rk1NM3d6VnhvSG5ZdlR1RW5HUzU5MUZudVpLYjZnTDhCQ241SzBk?=
 =?utf-8?B?ZERTWVVyUzNVQ3pqZk82cWZTZ04yVjc3TVNLQi9MMUpmbkVnS0VFQk9EcnJz?=
 =?utf-8?B?S3VaYzR5YUNvSGJiNzlzb1Fia2ZNd3EvK3k2Q1FLc1R6U2lqbCtkbWt0WXBP?=
 =?utf-8?B?WUhWRVFpckg5RXhGUXdlVDlndG9mM3dhQjBZVktVaGIvWS9ZRTVNSG9SQm5Q?=
 =?utf-8?B?WXd1UlVxUm9xUjgzVnRCVjFQRHBqb1JZWXJkV1ZVVFZkMDBvemFPVWhGZ3dH?=
 =?utf-8?B?cWJuczlnb1psYjh5T1VHd3B5MzZmMG1HTmtEN2VSMHp3YmRZRnpuTk9rSm1x?=
 =?utf-8?B?K3FlS3BBZTJPRWNNczRneEx3YjZhSEZ1dEtNUkRVczJNZHlTazN0ZUhLV3ZC?=
 =?utf-8?B?T0Fqd2lIUlhoQjhseGpMdDl2SW5ZQy9TWjdaOXpmeWEwcCs2SFRncS9CNUNz?=
 =?utf-8?B?eXA5eSttNllxUTcxRVVkQXM3NCthMEJFOEhzKzRqU3pJZSs0Q0J5N09weFkv?=
 =?utf-8?B?TGtSNzlWaE9nUk51UFlFMS9hMmJmc280SjRlSit5Q0Q4UWhtNUNNcFpnU2Rm?=
 =?utf-8?B?Z2czWDZTcFhXMVhKbFNBOFVZVS9KYVBtWXA5TG14aVpKZXdkaVVZcE80UmhS?=
 =?utf-8?B?NWNJOVRaTmtVL0tjK2tSbEFsM3NxblZLamMwcjBVOVdZUEprRWRMckM4TnJX?=
 =?utf-8?B?MHFXWjlBUVh0QUZQN3NiNUVPMzR6bHg1a3Q3M3JGeE9rRHU2YjFEaGl5YjBq?=
 =?utf-8?B?NU9DQytNaS90bEZnT25DTGlLdkFFS0xWZ0VIMGE3VWNVVmo4WlFsWllFbG50?=
 =?utf-8?B?R2ZMTnVqMTg0UTJzbE1xZFhIQ252K2JhYVIwSU5JSVB3czJwWDRpRDBSQWRO?=
 =?utf-8?B?TkFPbjFEa2lsMDhFRXQxNFBJODRYSnBoQnVkRlNRWmdURW92UWtxY2Y1d1RH?=
 =?utf-8?B?Q0JyWkxtb01mNUx2alpaa1FFaTI4anhzUXQzbnFlUmtCQy9DWW9aNHlQMFJO?=
 =?utf-8?B?NDc5U0RuZUxTUGkvWmQzSjZZcjdpUEpTaUNhTWVXemNPbmkzT3QxbzN0R0N3?=
 =?utf-8?B?ZFVDdng5N0ErUlpwd3lxcVdSOFNCUUVabGF5RmZiYVVMNjNQallTdElDMUZj?=
 =?utf-8?B?c1N2SDZydjdUeG51blBiT3E1VnNGS09kME0yNC9aeGRPN1Z5YnlLeC9vMXN0?=
 =?utf-8?B?UnZheTBldCszVWt4RkRyYmM0TzdYWXJ2RGNoRGdvRWFVZTljN1Z0TGVJRTlv?=
 =?utf-8?B?M3hxZU5BenBITXRyUGdreHRDS3o3cnZYT1YrenQrRGtRTmpLTVRKRHFrNith?=
 =?utf-8?B?S0hCQ0o2SDlzMVdlajVGRlAvcTk0UzQvQnRIZzY2SkdLakoyZmVzQUV1N1Ir?=
 =?utf-8?B?RjFFaWpVZVVSYkYxUHpZQzg2UUtqL0RidXdROXQ5TDcxN3V4eS9ka29sUXZh?=
 =?utf-8?B?cDNtVFhnVDY4TDZBL3lQOStsbTJCUWdsaVFESEZCZGt6YjA4ZkxYbVgyQUFC?=
 =?utf-8?Q?dylmPl6G7Ekz6z7Ogu5OL7zzA=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWtFRkZMRXUxNU5FVlczT3NweHFDMStnU1Vua0U4dVdEOHgramFmQUJUNlJN?=
 =?utf-8?B?S1ErNzg2T0dMKzlNRmNjODVXSVF4VC9vU1doaGwyNkJ3aDhJeWF1TjlXZklT?=
 =?utf-8?B?LzZMSy93RlFwTlJMMjlMU1J3L3BGaUVLUWdUcTVjcTdQKzE5QTkvSThlU3dt?=
 =?utf-8?B?NXkvKzQ0azNTMkJUcUJZNnhjMVRXVFFFcHNpYTRiMnpZais0ejhZT2dnS1pI?=
 =?utf-8?B?MzBhK1pQY1RZMWNPdnp5eE9EVFdhYW8rVlhzeDEyMFhmSk8zeTd4N2I4RUl0?=
 =?utf-8?B?Zzc2bm9SYjNtNkY4bWozdndVanR0K1J6aEFlMk5PUzJEdkk3Z1RTUVAydHIr?=
 =?utf-8?B?TlZzeW85VFhKV0lZMGw1enIzL1hGUHpUSTFYWnBFNXNubm92N1Y4MnR0NGJD?=
 =?utf-8?B?OTdIQ2t1Z3NOMmVOZWVhR0N6UytuT2lhNHFPN3lzNjltQjd1T1Zjc0NsMGpH?=
 =?utf-8?B?UlNxSVVyVmxZMlV5ZkFFQ2wzRHF4NE50eE9oNmc4d2lRU0dzZ01pNWZQNUFZ?=
 =?utf-8?B?RzZWSmZxTjZhMjEzRlJ5MUNXbHlvWlF2V1k3SUFMK01ic1V0cTlJTnlBMm45?=
 =?utf-8?B?bisxNHhxQzZuWDF2cnoxSVp5WXFCbUpZS1RUc3NZUXpLcFFPbXVMUWJXdW5N?=
 =?utf-8?B?RlpTVkZYZUdEcWZMaHloTGs2YXRtaFZRUVd0eER3ek1lQ1gwY3l6SXowVkp1?=
 =?utf-8?B?NEFuL2hEQnl6K1FvaWdYYUJ5by9MSFVSeGtpdUpGMHBGTFlkc2JXcEV6aVBO?=
 =?utf-8?B?YXQyRGdJQnM1bUczV0wzUGVOM2llUHRyU0lJVHJjU2RDTldhRWNleVZxUThy?=
 =?utf-8?B?bytPNXBpZ2lMQXpjN1YzRXBjQ0ZlQkJKZmFoZEpJZ3IxdnpOVXo2aXdQZDlZ?=
 =?utf-8?B?UXdUNFZpZlNUYUxsK3NyS05FaE00d3UybGRUcUxSVzgreHhjaExVYyt3aHhU?=
 =?utf-8?B?Ky9VWDdxSXR0eFE4dmE4ZmlqaWFVUHU3RVU4WE5VUGdTUFJ2NUo3VW0yc1Fv?=
 =?utf-8?B?YXpoNWZzeUV1QzJvVzZsVEQ4U2VqTjh4UjRXQzlRV0JYMzBIV1VUNGhPUmN6?=
 =?utf-8?B?blJCL3ZPRHlFQVRpbktEaHd3QW5wMm9PYzhHUmUyblJZTzFVbWphVTgrVG14?=
 =?utf-8?B?THRZNHd0bnhtWVBJSk8yWGowYWJKenZoK2MxTHdGQ2Y4RHFocTdmSU1mbGtN?=
 =?utf-8?B?ZmNmV0crRmpYYW9rdHJxc0cwVGNKQXJPOUNXeFJOa09aU3hNS2tzSitQei90?=
 =?utf-8?B?UEo2WUxlRTM4QS9nS3R3SnZUUTBlZm55OWRvRXU2elhDNHNNc0RORzJHZFlx?=
 =?utf-8?B?aGx3SW9oUEhrQ09RRlFtMUh3SnZmNGw0N2lxLzR1aVdQV004dVg4ZHN2Ykw5?=
 =?utf-8?B?NjVZQjhiY29oMi9qQmp1cWxvSmt1NVBCdGhRL1R4bjRHU2lCYmFXNUZ1Q0pN?=
 =?utf-8?B?U3FySUpEb2FzbjJtdk5NcnUzNkhlamsxWGxPVkRGenltcTMydHRMNlBKcERS?=
 =?utf-8?B?RlJnZGk1QTJxdmp0QTFDbzdRelBDS0dMTTEyWUtJQWRmbDI5UnNqK05HaWJh?=
 =?utf-8?B?WUsweE4yNjVjRUlFckx6UzJPSkpSMzUwTGptZm9rbDBWdVpqY1RPdnFMQkZM?=
 =?utf-8?B?VGljSFZyL0ZaeVpmY2lSQWdsNnUySFExMGlKU2pxQ3h1dlNqUjI3cDBUSnhl?=
 =?utf-8?B?ZTlVTjZJTUdHRTBmaURxSTR4SHFLcVBvdHAzZGxYWmoxeVdNaVd2UWZkb2Zu?=
 =?utf-8?B?S1lBUzBEbDJyZXJhbHJaWWNCenpicENNS1BKNXAzMW5lbmtZejhTS01rQlRh?=
 =?utf-8?B?cnBISE0raFVVZm9hbXZpUllZdlF5VVBvZzBDK0ZTNjM1L0l0LzZ2bi9iZFp5?=
 =?utf-8?B?U21QRTNGdTdEb25kSS84cEVGcDRZRFJXS3NWa1RYWjJUSVE0Tlo2TlkvR1Bj?=
 =?utf-8?Q?D7SmajUxzPnrZy/uj7D4pKuK8eIAX+tB?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e13a452c-0861-450f-4929-08df674e34ac
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:56:10.2826
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB666023

> On Sun, 27 Dec 2026 06:12:37 +0000 Jiaming Fan wrote:
> > On suspend, freeze tears down the queues. If restore then fails, the
> > queues are gone but the driver does not know it. Reading the stats late=
r
> > uses the freed queues (use-after-free), and unbinding the driver does
> > the teardown a second time (oops).
> >=20
> > freeze sets the detached flag on the netdev, and it stays set until
> > restore succeeds. So use that flag: if it is set, do not touch the
> > queues.
> >=20
> > Open and attach must be atomic, so do both under RTNL. Otherwise close
> > can run after open but before attach. It still sees a detached netdev,
> > so it does nothing, and NAPI stays enabled on a netdev that is down.
> >=20
> > Found by an AI code review agent while looking at the virtio_console fi=
x
> > for the same failure [1]. Reproduced in QEMU by injecting an allocation
> > failure with failslab; the kernel was not modified. The reproducer
> > passes with the fix. The kernel selftests were not run.
>
> Maybe this is correct but I think we should step back and first ask what
> state we want to leave the device in after failed resume.

Stepping back is exactly what I was hoping for.=20

I don't like this patch myself. And indeed, it was written by AI, while=20
reviewing Jia Jia's virtio_console patch [6].

I think the key question is: what state is the device in when restore
fails?

On suspend the driver does two things:
1. mark eth0 as detached
2. tear down the queues
Restore does the same in reverse

When restore fails, eth0 is still detached and the queues are still gone,=20
the same as during suspend. No state transition is needed.

The other two options are to close the netdev or to unregister it. Both
need one more step in the code to get there, and that may not be a good
idea:

1. The failure may be just this once. The hardware may be fine, and the
   next suspend/resume may bring it back. Rafael said [1]:

     In many cases the device that failed to resume will not work
     correctly in the working state, but attempting to suspend it again
     may be fine. It may recover after the next suspend-resume cycle even
     sometimes.

   If we close it, the next resume can work and the netdev still stays
   down.

2. Up or down is the user's call. It should read:

     eth0: <NO-CARRIER,BROADCAST,MULTICAST,UP> ... state DOWN

   The NIC can't be used now, so "state" should become DOWN. UP should
   stay, because that is what the user asked for.

   `Documentation/networking/operstates.rst` says:
     Administrative state is the result of "ip link set dev <dev> up or
     down" and reflects whether the administrator wants to use the device
     for traffic.

   v3 doesn't do this yet. Let's settle the state first.

3. A virtio NIC resumes like this:

     virtio_pci_restore()
       virtio_device_restore()
         virtnet_restore()

   Close or unregister would naturally go in virtnet_restore(). If
   virtio_pci_restore() fails first, not a line of it runs.

I looked at other drivers. fbnic keeps IFF_UP when resume fails [2].
Should virtio_net do the same?

I couldn't find any agreement on what a failed resume means. Some don't
close (bcmgenet [3], ngbe [4]), some do (wireless [5], and on some errors
vmxnet3_resume() and skge_resume()).=20

Rafael thinks drivers differ too much for the PM core to handle it in a uni=
form way [1].=20
So every driver falls into the same hole, and everyone fixes it differently=
.

virtio doesn't define this case either, so I sent an RFC to discuss it
[7].

So my answer is: if restore fails, treat the device as still suspended.

So, what do you think, Jakub?

I=E2=80=99d like to nail down the direction first, and then post v4.

[1] https://lore.kernel.org/all/CAJZ5v0hSohUZvJcVcQzy_DdSyPVppOABk0HELsa3dp=
vf12LMPQ@mail.gmail.com/
[2] 4bcc4a92c603 ("eth: fbnic: reset num_napi when the napi vectors are fre=
ed")
[3] 1c1f51c3ee9c ("net: bcmgenet: recover from a failed resume")
[4] 6986ff35f5bb ("net: ngbe: propagate resume errors to the PM core")
[5] 65bec836da83 ("cfg80211: shut down interfaces on failed resume")
[6] https://lore.kernel.org/all/20261211042721.28865-1-physicalmtea@gmail.c=
om/
[7] https://lore.kernel.org/all/OS3PR01MB10251C014940337C397CE8A51E75F2@OS3=
PR01MB10251.jpnprd01.prod.outlook.com/


> My intuition is that we should unregister or at least close the dead
> netdev?
>
> > @@ -5830,17 +5857,24 @@ static int virtnet_restore_up(struct virtio_dev=
ice *vdev)
> > =20
> >  	virtio_device_ready(vdev);
> > =20
> > +	rtnl_lock();
> >  	if (netif_running(vi->dev)) {
> > -		rtnl_lock();
> >  		err =3D virtnet_open(vi->dev);
> > -		rtnl_unlock();
> > -		if (err)
> > +		if (err) {
> > +			rtnl_unlock();
> >  			goto err_destroy_pools;
> > +		}
> > +	} else {
> > +		/* The device may have been closed while detached, leaving the
> > +		 * queues stopped by detach. Attach only wakes a running device.
> > +		 */
> > +		netif_tx_start_all_queues(vi->dev);
>
> We are starting queues on a device which is not open?
> The comment you(r LLM) added is impenetrable to my human mind.
> It should explain why you're starting queues on a closed device.
> --=20
> pw-bot: cr
>
