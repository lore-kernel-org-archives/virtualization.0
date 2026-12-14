Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259826;
	b=A3Vl8CLYfq9R/2VyMpgAWCaYturgGn3Cf5xfPZ5+CfvbboopwY3Q7KfnwwBBnnO4bZ0z
	 29jmzfleKlLFQY8QlsOKAlpC5GzD4VYAbVkbpg2H/ZP1e7DzzXcK9bAntf4D03BTzeTQI
	 A6my+r19iDl6QHmzvTvdvrOWPNDdzELQTZivaQd37ky9FeJ+uS0OvVAQ0hTn4VvI9WxkE
	 wEedOnEjsMKB4KuVhOk0ME6SbGja56HIogp5ZWqgYzAiFe+G/bhBmqSKX6HWcqdl5aNCa
	 Q/U+D3X4BzUUSC44+fUerCd87IloR3XATUNc2V5f0sXotZZ04EoJdNluf189mZkq5Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JzcP30Y8I3IGtpaPML635z82OneBh7LrobEnxDrrdNI=;
	b=xp7PMqaBMltMoqHzSRBQ6a4SQDpbNp9c8S4qB5Joa9eHrJ6LecWgxl7krfmAEKsaOFuN
	 ipGERpcZnU4o6/AWhMTrFYSNQ6S3GLkd2SPJUjdxM0st2Mx22kMlRzLk8b6qqoZw2KSgL
	 Szik+5e1B6GS7plCc5dAEJlxlOM4a+PxuYxLtCuLNGL9DYjxnXITkHW0dnr0bppTQSDZZ
	 v2iKrK24fHJp1XvXpxTVHlqR4CcxaQdEvM63DXHVIHviIdo8YatAwMzI5xIAz1kaC/B13
	 Lnv+G+VHv467plm621lkNjMQzyw6wTgTS8Q6pY7QWPzP/7upNMVzRm4g4YquPTSC8ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LMn20qyL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.33
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011033.outbound.protection.outlook.com [52.103.12.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACDE606A68E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACDE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LMn20qyL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d3R0X0PAqHsdGZ5wPuZRVEzL34keLobgzm9efBXPg4Ny4+RAlN+eYR0QvTiAdk9W2vMa2VBlOekaYD28jtg4T86t/+lMnVl9yNro+se91mT+P3Kb0rWgD5uSH6zOPNZ7riZ9S1ZLALlO8tllZy0/hjVjL1CZ2xfDRBpS53RVze0q9V6ZyKpEkqJc4frePg4Fbq/Oh7m1FBu5XJmEFgwEx5YEy0w8ziEy2k0JV3i735CIHxjPSqINQNci3fvr46VO6/eTAsSWffOZPn1PdLWeSUlHrLkxXrFUWXGpcyxlYdhV3X6wy4vYtC6JR62AM+PRxBZD1I0bnkJjmupkPm38gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JzcP30Y8I3IGtpaPML635z82OneBh7LrobEnxDrrdNI=;
 b=JsFBuJ2gJrikXJFEb29VyltuNBForIyjouIjjTwhRWwnxhIDOyl5MaLrV88+Uvx5Vcx0ZYgHKto8lPxFQ2RqURSf12PUQHcjZjQdBLWF65cVOYEAhwzI1Wv4hxR+H2+DPQh+NbBXR+aw7z1OvN0tBQPTC5noIqhWa+GdFr/KEAr8QH2ba11Qduxz3er8VpDhM5SyL59HPEBDEWX4R3uag/AJ14rBFoyoOunccCjtbi+vzOEnnw9TajaC6BYJzlwVGlQH7+Oz8+R46v3p4YU/uMzc3V6VWv7YcjdVyhRwRva1CjD3skErA43sW3eKzvPXXxtYhf/k9mJ9uwn3zhbKGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JzcP30Y8I3IGtpaPML635z82OneBh7LrobEnxDrrdNI=;
 b=LMn20qyLNqVnbagyYc/Tl6fyL2Hvwje01psprzdiwYMUodWXD+ZSS7BvoEresk0IQztStCdUZBCJreaWmqn7u1EKtCdIc0RO/s4F58bbbg94OpV4nkCah9GIczEetSrtBnCkMNBDV3azskVQhOkT9OXYxDxOPxdo+C/tMHAIhcMTsQuNvG7Fa9p3m0nxPHuChSaDXCpnz7EuhrBei/+FFNIn9mIHtAfNQ1F3vsvZfVNoHpa/FQ0UJAGqzU9zglVu2+UPz5WpClSBR24lc70cSQkkXj/ChUbmcUU+OK5qv0nTn0H8idUAAJYo62KSah62jNk3zlkUDD3sJPY8633Zwg==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 PH7PR20MB5211.namprd20.prod.outlook.com (2603:10b6:510:1ae::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:50:22 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:50:22 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
	<jasowangio@gmail.com>, Eugenio Perez Martin <eperezma@redhat.com>,
	"xuanzhuo@linux.alibaba.com" <xuanzhuo@linux.alibaba.com>
CC: "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] vduse: avoid leaking IOVA domains on vdpa_dev_add() re-add
Thread-Topic: [PATCH] vduse: avoid leaking IOVA domains on vdpa_dev_add()
 re-add
Thread-Index: AQHdi9oLfbx1r74Mc0+tPs8zMsWpcg==
Date: Mon, 14 Dec 2026 14:50:22 +0000
Message-ID:
 <DM5PR20MB2134EA379260F9395F875A71D2502@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|PH7PR20MB5211:EE_
x-ms-office365-filtering-correlation-id: 1d0e4651-c558-4f38-4d77-08df59f1946f
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|8060799015|19110799012|31061999003|24121999003|22091999003|15030799006|15080799012|41001999006|12121999013|19101099003|4140399003|25010399006|52005399003|26121999007|3412199025|440099028|102099032|40105399003|260806224601699006;
x-microsoft-antispam-message-info:
 =?gb2312?B?NndnM2o1VXhQbDdLTVdHQjhrQkdZeDRHSWVNb1g1WG9rcW8wUWZOSUIwYmVF?=
 =?gb2312?B?WHFUUG83Y1FvQWE2N1lDQy80clBveUEyMU1qaE8zUnQ2VkMwNUZhMXhOcXZs?=
 =?gb2312?B?d2lab1FRSnhHQnY2QUlXZlVkVGx2K0NuUzFiY1o1WUZzc2l2K0prZ3lvNlRl?=
 =?gb2312?B?cXNQTFlSSDVHOThFTmZIa2JuYUthZFI3dHc1UmthVUZPOHpnZTB6clRvTXRj?=
 =?gb2312?B?Z0lBR0pOQzNaTGYrWWNGR1JCM05Qd045QzZyYmU0Mi9sb0RJdHZycmJqMXdq?=
 =?gb2312?B?Z1dqME1EN2g2VzJpRFB2b1BXRGtQdlI2TmV3UlFYYTZzUUYwRWEvRFNOT1ZV?=
 =?gb2312?B?cWZIeXg3VzYwT1k1eGgrVzBENWE4Q0I0aUVEckZOZWZQUFpWZ1EvMTRrejl3?=
 =?gb2312?B?ZGlmMllFWjlCNmRlSHUwQmlDbDUzM1FkcXRiMldsOEdQY0h4bVptRmxvcGVB?=
 =?gb2312?B?U2lXYWx4OUJzZzlqUkZXeGdJci9vaTlHQUFlNG0wRzlaOE5XUXNvNlFvQk4x?=
 =?gb2312?B?K0lEN2dMaWdmNkNZQ2ZFVm9PL0VKcXZ3V05HdmZOakVMbTV3VHViQkNmS1BN?=
 =?gb2312?B?N0YwRTJxSjBkdSt2WlIzK0pMMTlmbWltQWk2d2NZbFBGQUx0bnRXby90L21Y?=
 =?gb2312?B?RUI5SnMrMDdmM1dNek1CU3dzQTZ6dCtIN3RMVVdiZXhJWnA2czRDcVFTNUVU?=
 =?gb2312?B?M0xTTWkyNEYwTWRzenpmTFQ1T2JrMWlUdE1uTi8wWDZPRkhvbG8rV214ekhO?=
 =?gb2312?B?TVZIU0VJMUt4SW9oYjNMbEozSkdPaEcwYWVjbHJ4Vlk4Z1lhTDBaZDhQbEdz?=
 =?gb2312?B?R0Z0RkppZlRPQzZrdkxCWjBJeXR4dEdvY2Z5QjlINFliZXR3bEdMYit5Slhj?=
 =?gb2312?B?TzRFazd6OERNYjRwS3QyTDYyNEhUMXUwVDY2S2V6TFYrcGUxWGZQMUZnZUxs?=
 =?gb2312?B?Z3hmUFBFQVNaZThHY1VpbFAwbEJ4eWpFS3VNb0crR3p6RmI2UmtNVWZLd241?=
 =?gb2312?B?aXFoMVJ1c2E5VWc5bktGTFFoUzdHZHBZSk1rQ1hmYW1uTXAzZHp3YmNnNzRw?=
 =?gb2312?B?WUZoekpIMGY1dGFjVy9YK09LclBscVhGNml4TlUzUnIxVkRJWmtrSFZVaG9x?=
 =?gb2312?B?Y1FkelN6Q2c3dFVydlI2WjJjWlJ4Vjg5WDJReVV3WGR3QUxEaU45M0NOM3pr?=
 =?gb2312?B?cmdTUTlSWEl0eUswU0RlUktFWGFkdVhVOGtJTENjeGtSUm5ya2xza0h2aUxR?=
 =?gb2312?B?VGpkb05zUm1LQ29ydm11aXBRSFJUSzJ1YjM4N3RlTHBZbTRWMmRuWEMvSWhU?=
 =?gb2312?B?Ri9iMndJODFkNUhqSTZWR3lDS2xlZCtvQjhkcGZxYTVmQ1hKNk14RFhBY0I4?=
 =?gb2312?B?Z0M5MWhDWW1kdFcrd3hsZ1BVazNYUFpUMjc5ZFFvd1BKZHIxeFJyRThPMzJU?=
 =?gb2312?B?Y3MwWlRtcnp6dUl0VnN0VzBUejhSQlBkeEZhMWpJeUZXMzN6VmhOZzlrcmpC?=
 =?gb2312?B?MTVkeFpBUlFnU2R6SXhnSnpkOXI5L0F0NzF3OGhsMHRWaGF0WUtKVHZJU1ZC?=
 =?gb2312?Q?qWXUU15Uaqu4YDuJpEGtk4Bc2HjhoewZXZlfpZzdJbB+Ua?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?ejlmcXVxaGR1VHgzSHlZQ1BlYTRGNTVuM2t2L3BKUVN3Mmtuc3JTMGFsQm1G?=
 =?gb2312?B?NFhwWGl1SGVtS0NUc0ZJaTNaYnprOHBwYXpMRHdUcVpTdE5EN1Y5V09BeGFC?=
 =?gb2312?B?Mm1WRDIwdGVFbjFXTy9wbCtDZkZSb1g4NkRHOXV6dDRiUWRuelRyRVFEcEY5?=
 =?gb2312?B?TjR1RU9HejVzcTdsdU1zcGlSNWFtZHlXVzVGZmMrejJTUis1Q2s4SnNWeko1?=
 =?gb2312?B?QmNCR3BpaHRweEpiRjd2VGI3bWdIeTcwd3hQTW1zQksxcUdSTWlqcmxwU1c5?=
 =?gb2312?B?RkJZUDRxdVRVQnp1Vk5nVHhGaWtNL2dxU09vTGp6ZUtEcUZUMHpiRTNQVjIr?=
 =?gb2312?B?U3JSYmVvTHFlLzhxd0FZWGViUjd5RGZlSVFMdzZOY0ZWRG9ScjYyb1BhcytI?=
 =?gb2312?B?N0ZkdVZvcVNhQTA3TUZnbjJFNTBhc1AzaW9aaTNXUWkvaEVEMlRuS0NkUlpO?=
 =?gb2312?B?MkkxLys1UDNmVStxMG82aHlxTU40RzhLcGVUbWVNNy94cHZKeEtBQXRVQjEx?=
 =?gb2312?B?TTVRckIycmRtNUZlMkliUnBMRUprRGY3UENQWmVNOE9TekJFTkFYN1Brbi8v?=
 =?gb2312?B?by9VMm5QTkdhQXViZ2U3aE85Zm11UGVNV2VOZEZiV1A2Z2ZmN1ovOXBwOW45?=
 =?gb2312?B?eThCdEIyVy9xWksvTHBYb254K3M5Q2ljMHlxUXZHdFNWMkRhSUVCZ3lmYWlB?=
 =?gb2312?B?QWV1bFgxcGpBaWtteC9ZOTkvekxPWVUwWGt1bnBDeXl0SWp3bld1Y2NtMmVn?=
 =?gb2312?B?QmpMLy9VdWlDWkxkUExLUlNjUzhoSnlibVo3NFlObUFRSmNTN0w2aDgrV3VS?=
 =?gb2312?B?RHVkTnQxWGE5dmk0QlZIKzR6NHhUTzk2MzBCd2JRcWFoU2NuMmpZVG5DT0xn?=
 =?gb2312?B?cnc2LytiVUNFOGRVeDlRT3FWUVBqMk4zMHRJbnpIKzM3dVljSk1KMGJpbXRB?=
 =?gb2312?B?bVBFbFplNGxwRWorcnE5TnBQakUwNElmNlNwWHpNVWkrT0kzUXJpcEgzS2Vo?=
 =?gb2312?B?bXk1NGJ2dGg5SlpoWnNRb0s1T3E2TWZrZERGUUpHOUR0OGhDRWhTZ3hkeGNT?=
 =?gb2312?B?alZQUGd4VGhldWJlRGVTdWwrdlFJajFuYUlEd0U5TnBCSmZqL2RQMGF2Ulg3?=
 =?gb2312?B?empra0pUOHlDeURDZkxoZ2Y2YUU2US9mN0JvcUxhUTZBWEVpN1d6V0daV2Jk?=
 =?gb2312?B?ZjA0N0t4Q3dlSGZuc0hTckUwMHRLZVg3eWFCOHRTTEFpWDlzUFVWV1lCcDlS?=
 =?gb2312?B?bzNtSGJ1ZnRybzdGZmFieDdTN3RENjJkRVhiNHBCdnRQR21udEFQbHpqVkpK?=
 =?gb2312?B?Z0VxTVhPajh1L1NkMGRsQitYQ25aTVNHRktUVCsyNXBpOE1meEpZUGU1ZTdX?=
 =?gb2312?B?RG1qb05LWnVSU0FIL2ZBVzNIZTltWUIyR3NIbjFzVG5nSlZjVnpDc09iWjY2?=
 =?gb2312?B?Z1ZON0x4cDQrbmREOFMwVEVNVXBNWGpTd1dJRXVGdmJiUTJXaHVlb3VCeHl1?=
 =?gb2312?B?NDZ6Y2Y3YWxNZXc0eUUvejdWeDJ4bC9Nd0VCbW53N1A2bmhDaW1xODJ4QUw3?=
 =?gb2312?B?cGlRbnE0b3V0dUtLWWEyS2VKVm53UDhnS2lZRzJBUGd6aGxVbVpUUEZGR2lm?=
 =?gb2312?B?aUlOZFFGaVd5MGwxY05YMmFkOURQZ1hJL2ZlRTkrd1Y5Rjl0ZVI1REVGbTlM?=
 =?gb2312?B?bXRwY2hBektGWW1GUHdCYzl6R0dQOXdVRVYwSmJ1bS9KTUJJK20xZm1MUzZo?=
 =?gb2312?B?R1FGZ3ByUmR0dlJsT2J6NzhmYXEyUEhWeUptN0YzbmJzbGlTQ3pjWG40Wkt2?=
 =?gb2312?B?RGF0enBoNFp3aytjcUFwdEsrZ0J5RlFTTWtIcytORFZzbEdKUlpXaDFyYTRn?=
 =?gb2312?Q?iQhjfabiagdcK?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d0e4651-c558-4f38-4d77-08df59f1946f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:50:22.1923
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR20MB5211

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKdmRwYV9kZXZf
ZGVsKCkgdW5yZWdpc3RlcnMgdGhlIHZEUEEgZGV2aWNlIHdpdGhvdXQgZGVzdHJveWluZyB0aGUK
cGVyLUFTSUQgSU9WQSBkb21haW5zIGluIGRldi0+YXNbXS4gVGhvc2UgZG9tYWlucyBzdGF5IGFs
aXZlIHVudGlsCnZkdXNlX2Rlc3Ryb3lfZGV2KCkuIFdoZW4gdmRwYV9kZXZfYWRkKCkgcnVucyBh
Z2FpbiBmb3IgdGhlIHNhbWUgVkRVU0UKZGV2aWNlLCBpdCBhbGxvY2F0ZXMgZnJlc2ggZG9tYWlu
cyB3aXRoIHZkdXNlX2RvbWFpbl9jcmVhdGUoKSBhbmQKb3ZlcndyaXRlcyB0aGUgZXhpc3Rpbmcg
ZGV2LT5hc1tpXS5kb21haW4gcG9pbnRlcnMuIEVhY2ggb3ZlcndyaXR0ZW4KZG9tYWluIGxlYWtz
IGl0cyBzdHJ1Y3QgdmR1c2VfaW92YV9kb21haW4sIGFub25faW5vZGUgZmlsZSwgdm1hbGxvYwpi
b3VuY2UgbWFwLCBhbmQgYW55IHJlZ2lzdGVyZWQgVU1FTS4KCkNoZWNrIGRldi0+YXNbMF0uZG9t
YWluIHVuZGVyIGRldi0+ZG9tYWluX2xvY2sgYmVmb3JlIGNyZWF0aW5nIGRvbWFpbnMsCm1hdGNo
aW5nIHRoZSBhbGwtb3Itbm9uZSBpbnZhcmlhbnQgYWxyZWFkeSBhc3N1bWVkIGJ5CmJvdW5jZV9z
aXplX3N0b3JlKCkuIFRyYWNrIHdoZXRoZXIgdGhpcyB2ZHBhX2Rldl9hZGQoKSBjYWxsIGNyZWF0
ZWQgdGhlCmRvbWFpbnMgc28gX3ZkcGFfcmVnaXN0ZXJfZGV2aWNlKCkgZmFpbHVyZSBvbmx5IGRl
c3Ryb3lzIG5ld2x5IGNyZWF0ZWQKZG9tYWlucyBhbmQgcHJlc2VydmVzIHByZS1leGlzdGluZyBv
bmVzLgoKRml4ZXM6IDA3OTIxMmY2ODc3ZSAoInZkdXNlOiBhZGQgdnEgZ3JvdXAgYXNpZCBzdXBw
b3J0IikKU2lnbmVkLW9mZi1ieTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2su
Y29tPgotLS0KVGVzdGVkIG9uIFJJU0MtViA2NC1iaXQgUUVNVSB2aXJ0IHdpdGggQ09ORklHX1ZE
UEFfVVNFUj15LApDT05GSUdfREVCVUdfS01FTUxFQUs9eSwgQ09ORklHX0tBU0FOPXksIGFuZCBD
T05GSUdfUFJPVkVfTE9DS0lORz15CmFjcm9zcyByZXBlYXRlZCBWRFBBX0NNRF9ERVZfTkVXIGFu
ZCBWRFBBX0NNRF9ERVZfREVMIGN5Y2xlcyBmb3IKbmFzPTEgYW5kIG5hcz0yIGRldmljZXMuCgog
ZHJpdmVycy92ZHBhL3ZkcGFfdXNlci92ZHVzZV9kZXYuYyB8IDI3ICsrKysrKysrKysrKysrKyst
LS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdmRwYS92ZHBhX3VzZXIvdmR1c2VfZGV2LmMgYi9k
cml2ZXJzL3ZkcGEvdmRwYV91c2VyL3ZkdXNlX2Rldi5jCmluZGV4IGY5NTMzNTNiNS4uOTNlY2Uy
MTdjIDEwMDY0NAotLS0gYS9kcml2ZXJzL3ZkcGEvdmRwYV91c2VyL3ZkdXNlX2Rldi5jCisrKyBi
L2RyaXZlcnMvdmRwYS92ZHBhX3VzZXIvdmR1c2VfZGV2LmMKQEAgLTI1ODUsNyArMjU4NSw4IEBA
IHN0YXRpYyBpbnQgdmRwYV9kZXZfYWRkKHN0cnVjdCB2ZHBhX21nbXRfZGV2ICptZGV2LCBjb25z
dCBjaGFyICpuYW1lLAogewogCXN0cnVjdCB2ZHVzZV9kZXYgKmRldjsKIAlzaXplX3QgZG9tYWlu
X2JvdW5jZV9zaXplOwotCWludCByZXQsIGk7CisJYm9vbCBkb21haW5zX2NyZWF0ZWQgPSBmYWxz
ZTsKKwlpbnQgcmV0LCBpID0gMDsKIAogCW11dGV4X2xvY2soJnZkdXNlX2xvY2spOwogCWRldiA9
IHZkdXNlX2ZpbmRfZGV2KG5hbWUpOwpAQCAtMjU5OSwxOCArMjYwMCwxOCBAQCBzdGF0aWMgaW50
IHZkcGFfZGV2X2FkZChzdHJ1Y3QgdmRwYV9tZ210X2RldiAqbWRldiwgY29uc3QgY2hhciAqbmFt
ZSwKIAkJcmV0dXJuIHJldDsKIAogCW11dGV4X2xvY2soJmRldi0+ZG9tYWluX2xvY2spOwotCXJl
dCA9IDA7Ci0KLQlkb21haW5fYm91bmNlX3NpemUgPSBkZXYtPmJvdW5jZV9zaXplIC8gZGV2LT5u
YXM7Ci0JZm9yIChpID0gMDsgaSA8IGRldi0+bmFzOyArK2kpIHsKLQkJZGV2LT5hc1tpXS5kb21h
aW4gPSB2ZHVzZV9kb21haW5fY3JlYXRlKFZEVVNFX0lPVkFfU0laRSAtIDEsCi0JCQkJCQkJZG9t
YWluX2JvdW5jZV9zaXplKTsKLQkJaWYgKCFkZXYtPmFzW2ldLmRvbWFpbikgewotCQkJcmV0ID0g
LUVOT01FTTsKLQkJCWdvdG8gZXJyOworCWlmICghZGV2LT5hc1swXS5kb21haW4pIHsKKwkJZG9t
YWluX2JvdW5jZV9zaXplID0gZGV2LT5ib3VuY2Vfc2l6ZSAvIGRldi0+bmFzOworCQlmb3IgKGkg
PSAwOyBpIDwgZGV2LT5uYXM7ICsraSkgeworCQkJZGV2LT5hc1tpXS5kb21haW4gPSB2ZHVzZV9k
b21haW5fY3JlYXRlKFZEVVNFX0lPVkFfU0laRSAtIDEsCisJCQkJCQkJCWRvbWFpbl9ib3VuY2Vf
c2l6ZSk7CisJCQlpZiAoIWRldi0+YXNbaV0uZG9tYWluKSB7CisJCQkJcmV0ID0gLUVOT01FTTsK
KwkJCQlnb3RvIGVycjsKKwkJCX0KIAkJfQorCQlkb21haW5zX2NyZWF0ZWQgPSB0cnVlOwogCX0K
LQogCW11dGV4X3VubG9jaygmZGV2LT5kb21haW5fbG9jayk7CiAKIAlyZXQgPSBfdmRwYV9yZWdp
c3Rlcl9kZXZpY2UoJmRldi0+dmRldi0+dmRwYSwgZGV2LT52cV9udW0pOwpAQCAtMjYyMCw2ICsy
NjIxLDkgQEAgc3RhdGljIGludCB2ZHBhX2Rldl9hZGQoc3RydWN0IHZkcGFfbWdtdF9kZXYgKm1k
ZXYsIGNvbnN0IGNoYXIgKm5hbWUsCiAJcmV0dXJuIDA7CiAKIGVycl9yZWdpc3RlcjoKKwlpZiAo
IWRvbWFpbnNfY3JlYXRlZCkKKwkJZ290byBlcnJfcHV0OworCiAJbXV0ZXhfbG9jaygmZGV2LT5k
b21haW5fbG9jayk7CiAKIGVycjoKQEAgLTI2MzEsNiArMjYzNSw3IEBAIHN0YXRpYyBpbnQgdmRw
YV9kZXZfYWRkKHN0cnVjdCB2ZHBhX21nbXRfZGV2ICptZGV2LCBjb25zdCBjaGFyICpuYW1lLAog
CX0KIAltdXRleF91bmxvY2soJmRldi0+ZG9tYWluX2xvY2spOwogCitlcnJfcHV0OgogCXB1dF9k
ZXZpY2UoJmRldi0+dmRldi0+dmRwYS5kZXYpOwogCiAJcmV0dXJuIHJldDsKCmJhc2UtY29tbWl0
OiAwYzJiYzdlNzdmOGE0NjEyNWQ2ZGEzN2EwNDg2MTJmZTdkZDRiZTI0Cg==
