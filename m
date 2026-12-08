Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730235;
	b=i9oEuqpdAngvJC/R2KmLcO0tXEjIRmkBXusCf29zdXOv8T/cWKtxNWw0nNr8HaYtE5nF
	 0J+W1P/iJC0PbI9OADdT/5+YHxGUgfQ5kZFKgYJHVvaBO2g1riiYnvFZqYOXmOZS5pZ0O
	 A+zx3wtHUAe1gY3rPeZ0PVXBAVZx122Zsaj1cW1jSToM8dP0TTmAVxMhHKv5V7Ls6MaVn
	 +NN0zJQBBlmCfabFInRs8FDfHJilqAuGe1uwVLnBmSNlFtjBr7YsElGwFiK7QGcP989md
	 LuxLrEIlQlIFW5yDk4SoLnOk2rQBDXHamS4sAc6Z8cGzLllviClmicMF6bydQ8u3vRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
	b=HSbUvD/te09Ejt5Ygzuj5ZAKL1UFGQqYJD6Fv49J3c35lKlGtirdpdOD5OSsk02/CPPi
	 juUo0Llk89ZY5diNDNloJ7P0gYwUhy2g2e9cIF7Re4TfMUGh1TRV5wYS/ir+1c0RxFV1d
	 FhwftMEsyudzZPBNKjFSmYi8tuDalXk27aIlzMLPaOjKjCr4DcUzXUHgN70dgVYl5xm3B
	 bvw0V4XgMovBGquiE/1h84CwzVSnyllRHNQiFZH4EEm49zdzcygVJ5Ilq0YB49R3OjtLl
	 uaNIfL3L2gkqhoQg8PMMq0AQgRCmXVKGgTbtYfDsVFGpT7siuMKaGogbDX2+LngII+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9eq7iNR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04184606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 11:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04184606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9eq7iNR
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11288975e9.1
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 03:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796730233; cv=none;
        d=google.com; s=arc-20260327;
        b=l2T4vxo+I8pe2kOpH29QDftsMCHVpFP4nTxU/QpHz7LWxWTayCpYn/ZKHz4aBL6XvT
         M2TAgr/4ze4CUapoA1E9fQChM+u1jKTU1g4mk1bbGW6ufDB99qcRxIJCpiKHeTL0r2TD
         kTvGqq50dcYYgSBYF2dHGqLiSxQ/1Kx2l1bEUuDau+eIyGcrgQDiH9uSdh9Ny6e7H1DM
         H+T8aRVjszCUhuzjEyAPDOAlnZYaRAYtzBa3NVu9XgAea2IycdaFIZOYQO/NYZB9oFtS
         HcWBOsHxexBbRiEyQlFqFrGeoK4JyeGOu3fcNFSu9P2jlzHhBC1PfcTiLJCPWuES6QFF
         9Qow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        fh=yWOsHsgs6z9AEOEgn9cymXkGDnv9YzbffTsZ36gjpu8=;
        b=oleMZbIeB3cZYaR66TGLQZzMRHY8NqoXRhV2cpKZaPgfE+OJH2DBlEm90MIGkaXg8B
         612GpIJblKHJltkLWH5oPK9mdZb/8PToptauq4IDphlj2TYEJ01osyv8JF7NgGidd06x
         espHbs4D39D//P5spK+4MHGsWkX4CJEziD09a5UnbloG3iTV/qDPcY65z85uck+gEv8v
         DFU/cd83OG6ykEfEv93aaVcPoXh22IrK6zzO4z0HQUhlGVv5uwTdGav4YWe6XgtQUsQm
         Pgecv6rxiLtqJ+gKtwPuDnmCdenO400JvLos4QO/RyQBN811dS1Ny/L9js/wWMHyhg2E
         wx/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730233; x=1797335033; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        b=b9eq7iNRz8h6+Vm3geZnuTtdAK6dVejUcEFGrHLbgipNCFEXsN9MQusGYg6Ai++9/Y
         c2G87B78UddO22foZsJvnTvAVQy15Zj6sSlHkkHL6rIN3nWwDPtTsyr1qzAguMwq77ao
         LflZX5+c3aTq8BFSnGooe3ryBSni11JNhDz4tHtzdeowbv4CKvgP7QJVwiRUQBwWXgFe
         5Joghd0usmYEjITzN9OrMT80kwfIOOYnz9A2J0UIMlG+uiEHt/751uRvpVkumzXya0Wj
         4836dT6l1tx/Jh3e0qpy8vmWzsz9WOxveeEQI/wGSYqzhZPtngCdEgM+d7BBWgucPIRv
         6KLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730233; x=1797335033;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=knJbise9te59SO1oJcveXi+uCB18UTaqtzWs6GF2BiY=;
        b=KZ2y78OeQ5Bs25p7ciNE2MD9IidWM+U25X5EvMtHIOQJbDsaHjqerzIVpk5DArd8Ft
         kmSGKO+IEPNvf+L6JxD64tpZ6t8vtxEHG7bi282+e6RfZc77/mYM3tObTJcA5TfsEBgJ
         w13DgxPBuW0/tTCqLOIg066i7ht9Pyw6sbDW2rMjL4sc0Cy5GBRo1IBtEcJKmz8A9MYI
         lfH3ui91eGX/b5WMlvMBLrakGTUyF6bchEbhGFK3CdJphMxrMlvBQ8A1d1Y/egCW+TAR
         XRILKzOoqQe6J46KxFTFH3QK4mZ4StlyOvy5yJIpbmuwyRRSRtOOJgRwZAD/Sc6hHqXm
         qcYQ==
X-Forwarded-Encrypted: i=1; AL+hErHxe8xW+imzBijaXf12bkyPJbJr4/Vepk2T9aNl8VJ8nm1pWfHFBr8ZbC2s4DNPkuo/WV5+DDDF+1chHICbfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhYBcKoGjs8gJCy6irwC1wOxN/MhlopZCMEYWaSw7NcK53WORu
	f8sLbUjTkabMciM3bQAbyawwTnRvp3OnE4i+7ysnNpOvkQuKiHSwSyma0qs1plhFGbthGPP/5zU
	EtiKH6XKNu3xyV1nK6lN+PSoBLHBW2y0=
X-Gm-Gg: AZFdTZdyMGzqBnAJ/dlk7VdeNxYDKK2OUBp+i7csN8ABpCgMdCp5Ix9batqas0uavyU
	Z8OWkIJwACERk4Bd4GhR3rIR7sGje/9QVEIJchwALipHVVfS1uJlyGJkmQW7bhpI5NRFCPYT6pz
	cbdBItdtZAN+wabhWYQiSzoWNoodeWELMja0V9ccdbavLKv6JO35hNO02IaLsiVWotY0XD0G034
	EETQOEjKsvYTAaDXNcdtcAxS2moZQQiP7h3V1GXzhbrhjV5cgRoVuesmDRGgu+5FFdqb8iXiJWl
	Q3V3kzEkVAvJS0TA/SqxEj5umshDSaVIofRvfN2M/zE7WnZjxljt3QQapTjR0OxY0CUjuhMlIhu
	8YiHwnuLhSIwUZe+KefCaRRy5Jt057f2Ad0bubyqdgzoDMh7Jg2VpTpCemCFyB6E+QIn5rtaL3Y
	N4mkel7vw+o/WeqCnK9nmA5owBnk/ydFk4HJ/Qnc4E
X-Received: by 2002:a05:6000:2410:b0:490:540:f95f with SMTP id
 ffacd0b85a97d-4d430450329mr23893914f8f.5.1796730233172; Tue, 08 Dec 2026
 03:43:53 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Date: Tue, 8 Dec 2026 20:43:41 +0900
X-Gm-Features: Aa3M54q2jxaHA0Jo0vnNunMFxRVnwhTDDbdg0xiVBtVxXlM8DJlEIW87CfjtATo
Message-ID: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
Subject: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup fails early
To: airlied@redhat.com, kraxel@redhat.com, dmitry.osipenko@collabora.com, 
	gurchetansingh@chromium.org, olvaffe@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000004e5ee606621ddb89"

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="UTF-8"

Hi all,

This patch stops a failed virtio-gpu execbuffer from releasing the
caller's file descriptor 0, which happens when virtio_gpu_init_submit()
returns early before out_fence_fd is set and leaks the file on fd 0.

The patch is attached as a plain text git format-patch file, because
Gmail web turns tabs into spaces inline. It applies with git am on
drm-misc-fixes (10e698163e92) and on mainline (36727e33dc6a).

The reproducer is a short Python script that runs as an unprivileged
user. I can post it if that helps with review.

Thanks,
Sanghyun Park

--0000000000004e5ee606621ddb89
Content-Type: text/plain; charset="US-ASCII"; 
	name="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Disposition: attachment; 
	filename="0001-drm-virtio-do-not-release-fd-0-when-execbuffer-setup.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxemrph30>
X-Attachment-Id: f_mxemrph30

RnJvbSAyNmI3ZjE0ZWNkOTU5ZmY2Mzc0ZThjNTc5MzVjYTVkZmY4YzY5MjFkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFpbC5jb20+CkRh
dGU6IFR1ZSwgOCBEZWMgMjAyNiAxMToxMzowOSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGRybS92
aXJ0aW86IGRvIG5vdCByZWxlYXNlIGZkIDAgd2hlbiBleGVjYnVmZmVyIHNldHVwIGZhaWxzCiBl
YXJseQoKdmlydGlvX2dwdV9pbml0X3N1Ym1pdCgpIGNsZWFycyB0aGUgc3VibWl0IHN0cnVjdHVy
ZSB3aXRoIG1lbXNldCgpIGFuZApvbmx5IGxhdGVyIHNldHMgc3VibWl0LT5vdXRfZmVuY2VfZmQg
dG8gLTEuIFRoZSB0d28gZXJyb3IgcmV0dXJucyBpbgpiZXR3ZWVuLCBhIGZhaWxlZCBmZW5jZSBh
bGxvY2F0aW9uIGFuZCBhIGZhaWxlZAp2aXJ0aW9fZ3B1X2ZlbmNlX2V2ZW50X2NyZWF0ZSgpLCBs
ZWF2ZSBvdXRfZmVuY2VfZmQgYXQgMC4KdmlydGlvX2dwdV9leGVjYnVmZmVyX2lvY3RsKCkgdGhl
biBqdW1wcyB0byBpdHMgY2xlYW51cCBsYWJlbCwgd2hlcmUKdmlydGlvX2dwdV9jbGVhbnVwX3N1
Ym1pdCgpIGRvZXM6CgoJaWYgKHN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID49IDApCgkJcHV0X3VudXNl
ZF9mZChzdWJtaXQtPm91dF9mZW5jZV9mZCk7CgpUaGlzIG1hcmtzIGZpbGUgZGVzY3JpcHRvciAw
IG9mIHRoZSBjYWxsaW5nIHByb2Nlc3MgYXMgdW51c2VkIHdoaWxlIGl0cwpmaWxlIGlzIHN0aWxs
IGluc3RhbGxlZC4gVGhlIG5leHQgZGVzY3JpcHRvciBhbGxvY2F0aW9uIHJldHVybnMgMCBhbmQK
ZmRfaW5zdGFsbCgpIG92ZXJ3cml0ZXMgdGhlIHNsb3QsIHNvIHRoZSBmaWxlIHRoYXQgd2FzIG9u
IGZkIDAgaXMgbmV2ZXIKcmVsZWFzZWQ6IHRoZSBzdHJ1Y3QgZmlsZSBhbmQgZXZlcnl0aGluZyBp
dCBwaW5zIHN0YXkgYWxsb2NhdGVkIGFmdGVyCnRoZSBwcm9jZXNzIGhhcyBleGl0ZWQuCgpUaGUg
c2Vjb25kIGVycm9yIHJldHVybiBkb2VzIG5vdCBuZWVkIG1lbW9yeSBwcmVzc3VyZS4KZHJtX2V2
ZW50X3Jlc2VydmVfaW5pdCgpIHJldHVybnMgLUVOT01FTSBvbmNlIHRoZSA0MDk2IGJ5dGVzIG9m
IHBlci1maWxlCmV2ZW50IHNwYWNlIGFyZSB1c2VkIHVwLCB3aGljaCBoYXBwZW5zIGFmdGVyIDUx
MiBzdWJtaXNzaW9ucyBvbiBhIHJpbmcKdGhhdCB3YXMgZW5hYmxlZCB3aXRoIFZJUlRHUFVfQ09O
VEVYVF9QQVJBTV9QT0xMX1JJTkdTX01BU0sgd2hlbiB0aGUKZXZlbnRzIGFyZSBub3QgcmVhZC4g
RXZlcnkgZnVydGhlciBzdWJtaXNzaW9uIG9uIHRoYXQgcmluZyB0aGVuIHJlbGVhc2VzCmZkIDAg
b2YgdGhlIGNhbGxlciwgc28gYW55IGNsaWVudCB0aGF0IGNhbiBvcGVuIHRoZSByZW5kZXIgbm9k
ZSBjYW4gbGVhawphbiB1bmJvdW5kZWQgbnVtYmVyIG9mIGZpbGVzLgoKU2V0IG91dF9mZW5jZV9m
ZCB0byAtMSByaWdodCBhZnRlciB0aGUgbWVtc2V0KCkgc28gdGhhdCBldmVyeSBlcnJvcgpyZXR1
cm4gbGVhdmVzIGEgdmFsaWQgdmFsdWUgYmVoaW5kLgoKVGVzdGVkIGluIFFFTVUgMTAuMCB3aXRo
IHZpcnRpby1ncHUtZ2wgKHZpcmdscmVuZGVyZXIgMS4xKSBvbgpkcm0tbWlzYy1maXhlcywgeDg2
XzY0IHdpdGggS0FTQU4gYW5kIGxvY2tkZXAsIHVzaW5nIGEgcmVwcm9kdWNlciB0aGF0CnJ1bnMg
YXMgYW4gdW5wcml2aWxlZ2VkIHVzZXIuIEl0IHN1Ym1pdHMgNTEyIGZlbmNlcyBvbiBhIHBvbGxl
ZCByaW5nCndpdGhvdXQgcmVhZGluZyB0aGUgZXZlbnRzLCB0aGVuIHJlcGVhdGVkbHkgcHV0cyBh
IDQgTWlCIG1lbWZkIG9uIGZkIDAKYW5kIHN1Ym1pdHMgb25jZSBtb3JlLiBXaXRob3V0IHRoaXMg
Y2hhbmdlIGV2ZXJ5IGZhaWxpbmcgc3VibWlzc2lvbgpmcmVlcyBmZCAwLCBhbmQgMzIgb2YgdGhl
bSBsZWFrZWQgMzIgZmlsZXMgYW5kIDEyOCBNaUIgb2Ygc2htZW0gdGhhdAp3ZXJlIHN0aWxsIGFs
bG9jYXRlZCBhZnRlciB0aGUgcHJvY2VzcyBoYWQgZXhpdGVkLiBXaXRoIHRoaXMgY2hhbmdlCnRo
ZSBzdWJtaXNzaW9ucyBzdGlsbCBmYWlsIHdpdGggLUVOT01FTSwgZmQgMCBpcyBsZWZ0IGFsb25l
IGFuZCBub3RoaW5nCmxlYWtzLiBPdXQtZmVuY2UgZmRzIGZyb20gVklSVEdQVV9FWEVDQlVGX0ZF
TkNFX0ZEX09VVCwgdGhlIGZlbmNlIGV2ZW50cwphbmQgbmV3IHN1Ym1pc3Npb25zIGFmdGVyIHRo
ZSBldmVudHMgaGF2ZSBiZWVuIHJlYWQgd29yayBhcyBiZWZvcmUuIE5vCm90aGVyIFZNTSB0aGFu
IFFFTVUgd2FzIHRlc3RlZC4KClNhc2hpa28gcG9pbnRlZCBvdXQgdGhlIGVhcmx5IHJldHVybiBw
cm9ibGVtIGluIGl0cyByZXZpZXcgb2YgdGhlCmZlbmNlIGFsbG9jYXRpb24gZml4IGZvciB0aGlz
IGZ1bmN0aW9uLiBUaGUgZXZlbnQgc3BhY2UgdHJpZ2dlciwgdGhlCnJlcHJvZHVjZXIsIHRoaXMg
Y2hhbmdlIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSB3b3JrZWQgb3V0IHdpdGggdGhlCmhlbHAg
b2YgYW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlLCBjbGF1ZGUtbXl0aG9zLTUtMiBhbmQK
Y2xhdWRlLW9wdXMtNS01KSwgd2hpY2ggYWxzbyByYW4gdGhlIHRlc3RzIGFib3ZlLgoKUmVwb3J0
ZWQtYnk6IFNhc2hpa28gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+CkNsb3NlczogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwOTA5MDkyODA1LjUxMzVEMUYwMEEzRUBzbXRwLmtlcm5l
bC5vcmcvCkZpeGVzOiBlNDgxMmFiOGU2YjEgKCJkcm0vdmlydGlvOiBSZWZhY3RvciBhbmQgb3B0
aW1pemUgam9iIHN1Ym1pc3Npb24gY29kZSBwYXRoIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcKU2lnbmVkLW9mZi1ieTogU2FuZ2h5dW4gUGFyayA8ejJhZDBuYW1AZ21haWwuY29tPgotLS0K
IGRyaXZlcnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS92aXJ0aW8vdmlydGdwdV9zdWJtaXQuYyBiL2RyaXZlcnMvZ3B1L2RybS92aXJ0
aW8vdmlydGdwdV9zdWJtaXQuYwppbmRleCAzZDM1MzI2ZGQ5Li40ZTMxOGNmYjAwIDEwMDY0NAot
LS0gYS9kcml2ZXJzL2dwdS9kcm0vdmlydGlvL3ZpcnRncHVfc3VibWl0LmMKKysrIGIvZHJpdmVy
cy9ncHUvZHJtL3ZpcnRpby92aXJ0Z3B1X3N1Ym1pdC5jCkBAIC0zNzksNiArMzc5LDcgQEAgc3Rh
dGljIGludCB2aXJ0aW9fZ3B1X2luaXRfc3VibWl0KHN0cnVjdCB2aXJ0aW9fZ3B1X3N1Ym1pdCAq
c3VibWl0LAogCWludCBlcnI7CiAKIAltZW1zZXQoc3VibWl0LCAwLCBzaXplb2YoKnN1Ym1pdCkp
OworCXN1Ym1pdC0+b3V0X2ZlbmNlX2ZkID0gLTE7CiAKIAlpZiAoKGV4YnVmLT5mbGFncyAmIFZJ
UlRHUFVfRVhFQ0JVRl9SSU5HX0lEWCkgJiYKIAkgICAgKHZmcHJpdi0+cmluZ19pZHhfbWFzayAm
IEJJVF9VTEwocmluZ19pZHgpKSkKQEAgLTQwOCw3ICs0MDksNiBAQCBzdGF0aWMgaW50IHZpcnRp
b19ncHVfaW5pdF9zdWJtaXQoc3RydWN0IHZpcnRpb19ncHVfc3VibWl0ICpzdWJtaXQsCiAJc3Vi
bWl0LT5vdXRfZmVuY2UgPSBvdXRfZmVuY2U7CiAJc3VibWl0LT5mZW5jZV9jdHggPSBmZW5jZV9j
dHg7CiAJc3VibWl0LT5yaW5nX2lkeCA9IHJpbmdfaWR4OwotCXN1Ym1pdC0+b3V0X2ZlbmNlX2Zk
ID0gLTE7CiAJc3VibWl0LT52ZnByaXYgPSB2ZnByaXY7CiAJc3VibWl0LT52Z2RldiA9IHZnZGV2
OwogCXN1Ym1pdC0+ZXhidWYgPSBleGJ1ZjsKCmJhc2UtY29tbWl0OiAxMGU2OTgxNjNlOTI0Nzlj
OTQ4MGRjNDU0YmU3OTZhNzEwZmM2YTQzCi0tIAoyLjQ3LjMKCg==
--0000000000004e5ee606621ddb89--
